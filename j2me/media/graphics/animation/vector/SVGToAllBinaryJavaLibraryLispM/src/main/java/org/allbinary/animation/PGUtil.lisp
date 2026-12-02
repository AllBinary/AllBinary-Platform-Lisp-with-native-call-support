;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PGUtil (JObject)
  ())

(defvar PGUtil.jcell_instance :jnone)
(defun PGUtil.jstatic_instance ()
  (when (eq PGUtil.jcell_instance :jnone) (setf PGUtil.jcell_instance (PGUtil.jnew_0)))
  PGUtil.jcell_instance)
(defun (setf PGUtil.jstatic_instance) (value) (setf PGUtil.jcell_instance value))

(defun PGUtil.jnew_0 ()
  (let ((this (make-instance 'PGUtil)))
    (PGUtil.jinit_0 this)
    this))

(defun PGUtil.jinit_0 (this)
  this)

    
(defun PGUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (PGUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_flattenCubicBezier_12) (defgeneric jm_flattenCubicBezier_12 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12)))
(defmethod jm_flattenCubicBezier_12 ((this PGUtil) _x0 _y0 _x1 _y1 _x2 _y2 _x3 _y3 _outX _outY _count _maxPoints)
  (declare (ignorable this _x0 _y0 _x1 _y1 _x2 _y2 _x3 _y3 _outX _outY _count _maxPoints))
  (let (_fixedPoint _steps _t _mt _mt3 _mt2t3 _mtt23 _t3 _x _y _i)
  (declare (ignorable _fixedPoint _steps _t _mt _mt3 _mt2t3 _mtt23 _t3 _x _y _i))
    (block jreturn
        (setf _fixedPoint (FixedPoint.jm_getInstance_0))
        (setf _steps 10)
        (progn
            (setf _i 1)
            (block jbreak (loop while (<= _i _steps) do
                (block jcontinue
            (setf _t (jm_div_2 _fixedPoint (jm_toFixed_1 _fixedPoint (coerce _i 'double-float)) (jm_toFixed_1 _fixedPoint _steps)))
            (setf _mt (JR.i32 (- (slot-value _fixedPoint 'f_ONE) _t)))
            (setf _mt3 (jm_mul_2 _fixedPoint (jm_mul_2 _fixedPoint _mt _mt) _mt))
            (setf _mt2t3 (JR.i32 (* 3 (jm_mul_2 _fixedPoint (jm_mul_2 _fixedPoint _mt _mt) _t))))
            (setf _mtt23 (JR.i32 (* 3 (jm_mul_2 _fixedPoint (jm_mul_2 _fixedPoint _mt _t) _t))))
            (setf _t3 (jm_mul_2 _fixedPoint (jm_mul_2 _fixedPoint _t _t) _t))
            (setf _x (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ (jm_mul_2 _fixedPoint _mt3 _x0) (jm_mul_2 _fixedPoint _mt2t3 _x1))) (jm_mul_2 _fixedPoint _mtt23 _x2))) (jm_mul_2 _fixedPoint _t3 _x3))))
            (setf _y (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ (jm_mul_2 _fixedPoint _mt3 _y0) (jm_mul_2 _fixedPoint _mt2t3 _y1))) (jm_mul_2 _fixedPoint _mtt23 _y2))) (jm_mul_2 _fixedPoint _t3 _y3))))
            (if (< (aref _count 0) _maxPoints)
                (progn
                (setf (aref _outX (aref _count 0)) _x)
                (setf (aref _outY (aref _count 0)) _y)
                (setf (aref _count 0) (JR.i32 (+ (aref _count 0) 1))))))
                (setf _i (JR.i32 (+ _i 1)))))))))


(JR.classPackage "PGUtil" "org.allbinary.animation")

