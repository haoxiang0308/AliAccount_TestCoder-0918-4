C     Fortran subprogram to calculate dot product of two vectors
      SUBROUTINE DOT_PRODUCT(A, B, N, RESULT)
C
C     Calculate the dot product of two vectors A and B of length N
C
      IMPLICIT NONE
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
C
C     Initialize result to zero
      RESULT = 0.0
C
C     Calculate dot product
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
C
      RETURN
      END
C
C     Example program to demonstrate the subroutine
      PROGRAM TEST_DOT_PRODUCT
      IMPLICIT NONE
      INTEGER N
      PARAMETER (N = 5)
      REAL VEC1(N), VEC2(N), DOT_RES
      INTEGER I
C
C     Initialize test vectors
      DO I = 1, N
        VEC1(I) = REAL(I)
        VEC2(I) = REAL(I * 2)
      END DO
C
C     Call the dot product subroutine
      CALL DOT_PRODUCT(VEC1, VEC2, N, DOT_RES)
C
C     Print result
      PRINT *, 'Vector 1: '
      DO I = 1, N
        PRINT *, VEC1(I)
      END DO
      PRINT *, 'Vector 2: '
      DO I = 1, N
        PRINT *, VEC2(I)
      END DO
      PRINT *, 'Dot product result: ', DOT_RES
C
      STOP
      END