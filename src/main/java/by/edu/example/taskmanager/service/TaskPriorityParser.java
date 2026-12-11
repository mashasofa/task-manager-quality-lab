package by.edu.example.taskmanager.service;

import by.edu.example.taskmanager.exception.InvalidTaskPriorityException;
import by.edu.example.taskmanager.model.TaskPriority;
import org.springframework.stereotype.Component;

import java.util.Locale;

/**
 * Разбирает внешнее текстовое значение приоритета задачи (параметр запроса priority).
 *
 * <p>Регистр не учитывается: преобразование выполняется с {@link Locale#ROOT}, поэтому результат
 * не зависит от языковых настроек JVM. Некорректное значение не подменяется значением по умолчанию,
 * а приводит к {@link InvalidTaskPriorityException}, в которой сохраняется исходная причина.</p>
 */
@Component
public class TaskPriorityParser {

    /**
     * Преобразует строку в {@link TaskPriority}.
     *
     * @param rawValue значение параметра запроса; {@code null} означает, что параметр не передан
     * @return распознанный приоритет или {@code null}, если параметр отсутствует
     * @throws InvalidTaskPriorityException если значение не соответствует ни одному приоритету
     */
    public TaskPriority parse(String rawValue) {
        if (rawValue == null) {
            return null;
        }
        try {
            return TaskPriority.valueOf(rawValue.trim().toUpperCase(Locale.ROOT));
        } catch (IllegalArgumentException cause) {
            // Перевод технической ошибки в доменную с сохранением исходной причины (exception chaining).
            throw new InvalidTaskPriorityException(rawValue, cause);
        }
    }
}
