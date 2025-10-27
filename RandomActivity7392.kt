package com.example.randomapp

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class RandomActivity7392 : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main) // You can replace with your layout or use setContentView directly
        
        // Display a toast message
        Toast.makeText(this, "Hello from Random Activity!", Toast.LENGTH_LONG).show()
    }
}