package ao.co.isptec.lab04api.repository;

import ao.co.isptec.lab04api.model.User;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserRepository extends JpaRepository<User, Long> {
}

