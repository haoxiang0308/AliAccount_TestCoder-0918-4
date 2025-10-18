using UnityEngine;

public class MoverForward : MonoBehaviour
{
    public float moveSpeed = 5.0f; // Adjustable speed for movement
    
    void Update()
    {
        // Move the object forward in its local space
        transform.Translate(Vector3.forward * moveSpeed * Time.deltaTime);
    }
}