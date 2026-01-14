package com.anterachat.anterachat.service;

import java.time.LocalDateTime;
import java.util.Optional;
import java.util.Random;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import com.anterachat.anterachat.dto.SimpleRegisterRequest;
import com.anterachat.anterachat.dto.UserDataLoggedInResponse;
import com.anterachat.anterachat.dto.UserRegistrationRequest;
import com.anterachat.anterachat.exceptions.EmailAlreadyExistsException;
import com.anterachat.anterachat.exceptions.InvalidPasswordException;
import com.anterachat.anterachat.exceptions.PasswordAndConfirmationAreDiferentException;
import com.anterachat.anterachat.exceptions.TokenExpiredException;
import com.anterachat.anterachat.exceptions.TokenNotFoundException;
import com.anterachat.anterachat.exceptions.UserNotFoundException;
import com.anterachat.anterachat.model.User;
import com.anterachat.anterachat.model.VerificationToken;
import com.anterachat.anterachat.repository.UserRepository;
import com.anterachat.anterachat.repository.VerificationTokenRepository;
import com.anterachat.anterachat.security.JwtUtils;

@Service
public class AuthService {
    private static final int EXPIRATION_TIME = 15;

    private final PasswordEncoder passwordEncoder;
    private final Random random = new Random();

    private final VerificationTokenRepository tokenRepository;
    private final UserRepository userRepository;

    @Autowired
    private JwtUtils jwtUtils;

    public AuthService(VerificationTokenRepository tokenRepository, PasswordEncoder passwordEncoder,
            UserRepository userRepository) {
        this.tokenRepository = tokenRepository;
        this.passwordEncoder = passwordEncoder;
        this.userRepository = userRepository;
    }

    /**
     * Gera um código aleatório de 6 dígitos (000000 à 999999).
     */
    private String generateSixDigitToken() {
        int number = random.nextInt(999999);
        return String.format("%06d", number);
    }

    /**
     * Rota 1: cadastra / gera novo token
     * 
     * @param email O email do usuário
     * @return O token gerado (para fins de teste)
     */
    public String requestToken(String email) {
        String newToken = generateSixDigitToken();
        LocalDateTime now = LocalDateTime.now();

        Optional<VerificationToken> existingToken = tokenRepository.findByEmail(email);

        VerificationToken tokenEntity;

        if (existingToken.isPresent()) {
            tokenEntity = existingToken.get();
            System.out.println("-> token existente encontrado. Atualizando...");
        } else {
            tokenEntity = new VerificationToken();
            tokenEntity.setEmail(email);
            tokenEntity.setIsUsed(false);
            System.out.println("-> novo token para o email será gerado e persistido");
        }

        tokenEntity.setToken(newToken);
        tokenEntity.setCreatedAt(now);
        tokenEntity.setUpdatedAt(now);

        tokenRepository.save(tokenEntity);

        System.out.println("\n##########################################");
        System.out.println("TOKEN NUMÉRICO GERADO (TESTE): " + newToken);
        System.out.println("VALIDADE: " + EXPIRATION_TIME + " minutos a partir de: " + now);
        System.out.println("##########################################\n");

        return newToken;
    }

    /**
     * Rota 2: Confirmar se o token é válido e não expirou
     * 
     * @param email O email do usuário
     * @param token O token fornecidO
     * @return true se válido, false caso contrário
     */
    public boolean verifyToken(String email, String token) {
        VerificationToken foundedToken = tokenRepository.findByEmailAndToken(email, token)
                .orElseThrow(() -> new TokenNotFoundException("Token inválido."));

        if (foundedToken.getExpiryDate().isBefore(LocalDateTime.now())) {
            throw new TokenExpiredException("Token está expirado.");
        }

        foundedToken.setIsUsed(true);
        foundedToken.setConfirmedAt(LocalDateTime.now());
        foundedToken.setConfirmedAt(LocalDateTime.now());
        tokenRepository.save(foundedToken);

        System.out.println("-> Verificação bem-sucedida: Email e Token válidos e ativos!");

        // tokenRepository.delete(tokenEntity);

        return true;
    }

    /**
     * Rota 3: Cadastra um novo usuário no sistema
     * 
     * @param request DTO com os dados do usuário
     * @return O objeto User recém criado (ou nulo em caso de falha).
     */
    public User registerUser(UserRegistrationRequest request) {
        String baseNickname = request.getNickname().toLowerCase();
        String finalNickname = "@" + baseNickname + ":anterachat";

        if (userRepository.findByNickname(request.getNickname()).isPresent()) {
            throw new EmailAlreadyExistsException(request.getEmail());
        }
        
        if (!request.getPassword().equals(request.getConfirmPassword())) {
        	throw new PasswordAndConfirmationAreDiferentException();
        }
        
        User newUser = User.builder()
                .firstName(request.getFirstName())
                .lastName(request.getLastName())
                .email(request.getEmail())
                .phoneNumber(request.getPhone())
                .nickname(finalNickname)
                .build();

        String hashedPassword = passwordEncoder.encode(request.getPassword());
        newUser.setPassword(hashedPassword);

        return userRepository.save(newUser);
    }

    /**
     * Rota 4: Efetua o login do usuário
     * 
     * @param email    O email do usuário
     * @param password A senha do usuário
     * @return O objeto User logado (ou nulo em caso de falha).
     */
    public UserDataLoggedInResponse login(String email, String password) {
        Optional<User> optionalUser = userRepository.findByEmail(email);
        if (optionalUser.isEmpty()) {
            throw new UserNotFoundException("Usuário não encontrado");
        }

        User user = optionalUser.get();

        if (!passwordEncoder.matches(password, user.getPassword())) {
            throw new InvalidPasswordException("Senha inválida");
        }

        String token = jwtUtils.generateToken(user.getEmail());

        UserDataLoggedInResponse response = UserDataLoggedInResponse.builder()
                .success(true)
                .message("Login realizado com sucesso!")
                .data(
                        UserDataLoggedInResponse.UserData.builder()
                                .token(token)
                                .firstName(user.getFirstName())
                                .lastName(user.getLastName())
                                .email(user.getEmail())
                                .phoneNumber(user.getPhoneNumber())
                                .nickname(user.getNickname())
                                .build())
                .build();

        return response;
    }

    /**
     * Rota 5: Solicita o reset da senha do usuário
     * 
     * @param email O email do usuário
     * @return O token gerado para o reset da senha (ou nulo em caso de falha).
     */
    public String requestPasswordReset(String email) {
        Optional<User> optionalUser = userRepository.findByEmail(email);
        if (optionalUser.isEmpty()) {
            throw new UserNotFoundException("Usuário não encontrado ou não existe.");
        }

        User user = optionalUser.get();
        return requestToken(user.getEmail());
    }

    /**
     * Rota 6: Confirma o reset da senha do usuário
     * 
     * @param email           O email do usuário
     * @param token           O token fornecido
     * @param newPassword     A nova senha do usuário
     * @param confirmPassword A confirmação da nova senha do usuário
     * @return true se o reset da senha foi bem-sucedido, false caso contrário
     */
    public boolean confirmPasswordReset(String email, String token, String newPassword, String confirmPassword) {
        if (!newPassword.equals(confirmPassword)) {
            throw new InvalidPasswordException("A nova senha e a confirmação devem ser iguais.");
        }

        Optional<User> optionalUser = userRepository.findByEmail(email);
        if (optionalUser.isEmpty()) {
            throw new UserNotFoundException("Usuário não encontrado ou não existe.");
        }

        boolean isValidToken = verifyToken(email, token);
        if (!isValidToken) {
            throw new RuntimeException("Token informado é inválido.");
        }

        User user = optionalUser.get();
        user.setPassword(passwordEncoder.encode(newPassword));
        userRepository.save(user);

        return true;
    }

    /**
     * Rota 7: Recupera a senha do usuário
     * 
     * @param header O cabeçalho da solicitação HTTP
     * @return Dados do usuário logado.
     */
    public UserDataLoggedInResponse getLoggedUser(String header) {
        String token = header.replace("Bearer ", "");
        String email = jwtUtils.extractEmail(token);
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new UserNotFoundException("Usuário não encontrado ou não existe."));

        return UserDataLoggedInResponse.builder()
                .success(true)
                .message("dados do usuário logados obtidos com sucesso!")
                .data(
                        UserDataLoggedInResponse.UserData.builder()
                                .token(token)
                                .firstName(user.getFirstName())
                                .lastName(user.getLastName())
                                .email(user.getEmail())
                                .nickname(user.getNickname())
                                .phoneNumber(user.getPhoneNumber())
                                .build())
                .build();
    }

    /**
     * Rota 8: Verifica se existe na tabela de usuários um usuário pelo email passado
     * @param email
     * @return true ou false
     */
	public boolean emailExists(String email) {
		return userRepository.findByEmail(email).isPresent();
	}

    /**
     * Rota 8: Verifica se existe na tabela de usuários um usuário pelo nickname passado
     * @param nickname
     * @return true ou false
     */
    public boolean nicknameExists(String nickname) {
        return userRepository.findByNickname(String.format("@%s:anterachat", nickname)).isPresent();
    }

    /**
     * Rota 10: Registro simplificado (nome, email, senha)
     * @param request dados do registro
     * @return User criado
     */
    public User simpleRegister(SimpleRegisterRequest request) {
        // Verifica se o email já está em uso
        if (userRepository.findByEmail(request.getEmail()).isPresent()) {
            throw new EmailAlreadyExistsException("Email já cadastrado");
        }

        // Gera um nickname automático baseado no nome
        String baseName = request.getName().toLowerCase().replaceAll("\\s+", "");
        String nickname = generateUniqueNickname(baseName);

        // Cria o novo usuário
        User newUser = new User();
        newUser.setFirstName(request.getName());
        newUser.setLastName(""); // deixa vazio, pode ser preenchido depois
        newUser.setEmail(request.getEmail());
        newUser.setNickname(nickname);
        newUser.setPassword(passwordEncoder.encode(request.getPassword()));
        newUser.setPhoneNumber(""); // deixa vazio
        newUser.setCreatedAt(LocalDateTime.now());

        return userRepository.save(newUser);
    }

    /**
     * Gera um nickname único adicionando números se necessário
     */
    private String generateUniqueNickname(String baseName) {
        String nickname = String.format("@%s:anterachat", baseName);
        
        if (userRepository.findByNickname(nickname).isEmpty()) {
            return nickname;
        }

        // Se já existe, adiciona números até encontrar um único
        int counter = 1;
        while (true) {
            String testNickname = String.format("@%s%d:anterachat", baseName, counter);
            if (userRepository.findByNickname(testNickname).isEmpty()) {
                return testNickname;
            }
            counter++;
        }
    }
}