<?php

class Car {
    private $brand;
    private $model;
    private $year;
    private $isRunning = false;

    public function __construct($brand, $model, $year) {
        $this->brand = $brand;
        $this->model = $model;
        $this->year = $year;
    }

    public function start() {
        if (!$this->isRunning) {
            $this->isRunning = true;
            echo "The {$this->year} {$this->brand} {$this->model} has started.\n";
        } else {
            echo "The car is already running.\n";
        }
    }

    public function stop() {
        if ($this->isRunning) {
            $this->isRunning = false;
            echo "The {$this->year} {$this->brand} {$this->model} has stopped.\n";
        } else {
            echo "The car is already stopped.\n";
        }
    }

    public function getStatus() {
        return $this->isRunning ? "running" : "stopped";
    }

    public function getBrand() {
        return $this->brand;
    }

    public function getModel() {
        return $this->model;
    }

    public function getYear() {
        return $this->year;
    }
}

// Example usage:
$myCar = new Car("Toyota", "Camry", 2022);
echo "Car: " . $myCar->getYear() . " " . $myCar->getBrand() . " " . $myCar->getModel() . "\n";
echo "Status: " . $myCar->getStatus() . "\n";
$myCar->start();
echo "Status: " . $myCar->getStatus() . "\n";