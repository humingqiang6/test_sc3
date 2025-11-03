#include <iostream>

class Rectangle {
private:
    double width;
    double height;

public:
    // Constructor
    Rectangle(double w, double h) : width(w), height(h) {}

    // Calculate area
    double getArea() const {
        return width * height;
    }

    // Calculate perimeter
    double getPerimeter() const {
        return 2 * (width + height);
    }

    // Getters
    double getWidth() const { return width; }
    double getHeight() const { return height; }

    // Setters
    void setWidth(double w) { width = w; }
    void setHeight(double h) { height = h; }
};

// Example usage
int main() {
    Rectangle rect(5.0, 3.0);
    std::cout << "Area: " << rect.getArea() << std::endl;
    std::cout << "Perimeter: " << rect.getPerimeter() << std::endl;
    return 0;
}