;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.opengles

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GLUtil (JObject)
  ((f_BYTES_PER_FLOAT :initform 0)
   (f_NULL_FLOAT_BUFFER :initform nil)))

(defvar GLUtil.jcell_instance :jnone)
(defun GLUtil.jstatic_instance ()
  (when (eq GLUtil.jcell_instance :jnone) (setf GLUtil.jcell_instance (GLUtil.jnew_0)))
  GLUtil.jcell_instance)
(defun (setf GLUtil.jstatic_instance) (value) (setf GLUtil.jcell_instance value))

(defun GLUtil.jnew_0 ()
  (let ((this (make-instance 'GLUtil)))
    (GLUtil.jinit_0 this)
    this))

(defun GLUtil.jinit_0 (this)
    (setf (slot-value this 'f_BYTES_PER_FLOAT) 4)
    (setf (slot-value this 'f_NULL_FLOAT_BUFFER) (jm_asFloatBuffer_0 (ByteBuffer.jm_allocateDirect_1 0)))
  this)

    
(defun GLUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GLUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_makeFloatBuffer3_3) (defgeneric jm_makeFloatBuffer3_3 (this p1 p2 p3)))
(defmethod jm_makeFloatBuffer3_3 ((this GLUtil) _p_a _p_b _p_c)
  (declare (ignorable this _p_a _p_b _p_c))
  (let (_b _buffer)
  (declare (ignorable _b _buffer))
    (block jreturn
        (setf _b (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* 3 (slot-value this 'f_BYTES_PER_FLOAT)))))
        (jm_order_1 _b (ByteOrder.jm_nativeOrder_0))
        (setf _buffer (jm_asFloatBuffer_0 _b))
        (jm_put_1 _buffer _p_a)
        (jm_put_1 _buffer _p_b)
        (jm_put_1 _buffer _p_c)
        (jm_position_2 this _buffer 0)
        (return-from jreturn _buffer))))

    
(unless (fboundp 'jm_makeFloatBuffer4_4) (defgeneric jm_makeFloatBuffer4_4 (this p1 p2 p3 p4)))
(defmethod jm_makeFloatBuffer4_4 ((this GLUtil) _p_a _p_b _p_c _p_d)
  (declare (ignorable this _p_a _p_b _p_c _p_d))
  (let (_b _buffer)
  (declare (ignorable _b _buffer))
    (block jreturn
        (setf _b (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* 4 (slot-value this 'f_BYTES_PER_FLOAT)))))
        (jm_order_1 _b (ByteOrder.jm_nativeOrder_0))
        (setf _buffer (jm_asFloatBuffer_0 _b))
        (jm_put_1 _buffer _p_a)
        (jm_put_1 _buffer _p_b)
        (jm_put_1 _buffer _p_c)
        (jm_put_1 _buffer _p_d)
        (jm_position_2 this _buffer 0)
        (return-from jreturn _buffer))))

    
(unless (fboundp 'jm_makeFloatBuffer_1) (defgeneric jm_makeFloatBuffer_1 (this p1)))
(defmethod jm_makeFloatBuffer_1 ((this GLUtil) _byteBuffer)
  (declare (ignorable this _byteBuffer))
  (let (_b _buffer _unsigned _v)
  (declare (ignorable _b _buffer _unsigned _v))
    (block jreturn
        (setf _b (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (jm_limit_0 _byteBuffer) (slot-value this 'f_BYTES_PER_FLOAT)))))
        (jm_order_1 _b (ByteOrder.jm_nativeOrder_0))
        (setf _buffer (jm_asFloatBuffer_0 _b))
        (setf _unsigned 0)
        (setf _v 0.0f0)
        (block jbreak (loop while (jm_hasRemaining_0 _byteBuffer) do
                (block jcontinue
            (setf _unsigned (logand (jm_get_0 _byteBuffer) #xFF))
            (setf _v (/ (coerce _unsigned 'single-float) 255f0))
            (jm_put_1 _buffer _v))))
        (jm_position_2 this _buffer 0)
        (return-from jreturn _buffer))))

    
(unless (fboundp 'jm_position_2) (defgeneric jm_position_2 (this p1 p2)))
(defmethod jm_position_2 ((this GLUtil) _buffer _newPosition)
  (declare (ignorable this _buffer _newPosition))
  (let ()
    (block jreturn
        (return-from jreturn (jm_position_1 _buffer _newPosition)))))

    
(unless (fboundp 'jm_rotateUVs_4) (defgeneric jm_rotateUVs_4 (this p1 p2 p3 p4)))
(defmethod jm_rotateUVs_4 ((this GLUtil) _uvs _angleDegrees _pivotU _pivotV)
  (declare (ignorable this _uvs _angleDegrees _pivotU _pivotV))
  (let (_angleRad _cosA _sinA _u _v _du _dv _ru _rv _i)
  (declare (ignorable _angleRad _cosA _sinA _u _v _du _dv _ru _rv _i))
    (block jreturn
        (setf _angleRad (JR.toRadians (coerce _angleDegrees 'double-float)))
        (setf _cosA (cos _angleRad))
        (setf _sinA (sin _angleRad))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length _uvs)) do
                (block jcontinue
            (setf _u (aref _uvs _i))
            (setf _v (aref _uvs (JR.i32 (+ _i 1))))
            (setf _du (- _u _pivotU))
            (setf _dv (- _v _pivotV))
            (setf _ru (+ (coerce (- (* (coerce _du 'double-float) _cosA) (* (coerce _dv 'double-float) _sinA)) 'single-float) _pivotU))
            (setf _rv (+ (coerce (+ (* (coerce _du 'double-float) _sinA) (* (coerce _dv 'double-float) _cosA)) 'single-float) _pivotV))
            (setf (aref _uvs _i) _ru)
            (setf (aref _uvs (JR.i32 (+ _i 1))) _rv))
                (setf _i (JR.i32 (+ _i 2)))))))))


(JR.classPackage "GLUtil" "org.allbinary.opengles")

