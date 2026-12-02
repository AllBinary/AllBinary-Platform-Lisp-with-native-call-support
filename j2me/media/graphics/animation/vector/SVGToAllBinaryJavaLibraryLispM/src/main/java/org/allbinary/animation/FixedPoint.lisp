;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass FixedPoint (JObject)
  ((f_ONE :initform 0)))

(defvar FixedPoint.jcell_instance :jnone)
(defun FixedPoint.jstatic_instance ()
  (when (eq FixedPoint.jcell_instance :jnone) (setf FixedPoint.jcell_instance (FixedPoint.jnew_0)))
  FixedPoint.jcell_instance)
(defun (setf FixedPoint.jstatic_instance) (value) (setf FixedPoint.jcell_instance value))

(defun FixedPoint.jnew_0 ()
  (let ((this (make-instance 'FixedPoint)))
    (FixedPoint.jinit_0 this)
    this))

(defun FixedPoint.jinit_0 (this)
    (setf (slot-value this 'f_ONE) (JR.i32 (ash 1 (logand 16 31))))
  this)

    
(defun FixedPoint.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (FixedPoint.jstatic_instance)))))

    
;; Java overload toFixed has the Lisp parameter classes of a later overload, which CLOS keeps

    
(unless (fboundp 'jm_toFixed_1) (defgeneric jm_toFixed_1 (this p1)))
(defmethod jm_toFixed_1 ((this FixedPoint) (_val real))
  (declare (ignorable this _val))
  (let ()
    (block jreturn
        (return-from jreturn (JR.d2i (* _val 65536.0f0))))))

    
(unless (fboundp 'jm_mul_2) (defgeneric jm_mul_2 (this p1 p2)))
(defmethod jm_mul_2 ((this FixedPoint) _a _b)
  (declare (ignorable this _a _b))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (ash (JR.i64 (* _a _b)) (- (logand 16 63))))))))

    
(unless (fboundp 'jm_div_2) (defgeneric jm_div_2 (this p1 p2)))
(defmethod jm_div_2 ((this FixedPoint) _a _b)
  (declare (ignorable this _a _b))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (JR.ldiv (JR.i64 (ash _a (logand 16 63))) _b))))))

    
(unless (fboundp 'jm_toInt_1) (defgeneric jm_toInt_1 (this p1)))
(defmethod jm_toInt_1 ((this FixedPoint) _fixed)
  (declare (ignorable this _fixed))
  (let ()
    (block jreturn
        (return-from jreturn (ash _fixed (- (logand 16 31)))))))


(JR.classPackage "FixedPoint" "org.allbinary.animation")

