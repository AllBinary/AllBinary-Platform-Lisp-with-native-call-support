;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PathParser (JObject)
  ())

(defun PathParser.jnew_0 ()
  (let ((this (make-instance 'PathParser)))
    (PathParser.jinit_0 this)
    this))

(defun PathParser.jinit_0 (this)
  this)

    
(defun PathParser.jm_tokenize_1 (_d)
  (declare (ignorable _d))
  (let (_tokens _sb _c _i _res)
  (declare (ignorable _tokens _sb _c _i _res))
    (block jreturn
        (setf _tokens (BasicArrayListD.jnew_0))
        (setf _sb (StringBuffer.jnew_0))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length _d)) do
                (block jcontinue
            (setf _c (JR.charAt _d _i))
            (if (or (or (or (or (= _c (char-code #\ )) (= _c (char-code #\,))) (= _c 9)) (= _c 10)) (= _c 13))
                (progn
                (if (> (jm_length_0 _sb) 0)
                    (progn
                    (jm_add_1 _tokens (jm_toString_0 _sb))
                    (jm_setLength_1 _sb 0))))
                (if (or (or (or (or (or (or (or (or (or (= _c (char-code #\M)) (= _c (char-code #\m))) (= _c (char-code #\L))) (= _c (char-code #\l))) (= _c (char-code #\V))) (= _c (char-code #\v))) (= _c (char-code #\C))) (= _c (char-code #\c))) (= _c (char-code #\Z))) (= _c (char-code #\z)))
                (progn
                (if (> (jm_length_0 _sb) 0)
                    (progn
                    (jm_add_1 _tokens (jm_toString_0 _sb))
                    (jm_setLength_1 _sb 0)))
                (jm_add_1 _tokens (JR.charString _c)))
                (progn
                (jm_append_1 _sb _c)))))
                (setf _i (JR.i32 (+ _i 1))))))
        (if (> (jm_length_0 _sb) 0)
            (progn
            (jm_add_1 _tokens (jm_toString_0 _sb))))
        (setf _res (JR.newArray nil (jm_size_0 _tokens)))
        (jm_toArrayType_1 _tokens _res)
        (return-from jreturn _res))))

    
(defun PathParser.jm_parsePath_4 (_d _outX _outY _maxPoints)
  (declare (ignorable _d _outX _outY _maxPoints))
  (let (_tokens _count _fixedPoint _curX _curY _startX _startY _idx _tok _cmd _x1 _y1 _x2 _y2 _x3 _y3 _y _x)
  (declare (ignorable _tokens _count _fixedPoint _curX _curY _startX _startY _idx _tok _cmd _x1 _y1 _x2 _y2 _x3 _y3 _y _x))
    (block jreturn
        (setf _tokens (PathParser.jm_tokenize_1 _d))
        (setf _count (vector 0))
        (setf _fixedPoint (FixedPoint.jm_getInstance_0))
        (setf _curX 0)
        (setf _curY 0)
        (setf _startX 0)
        (setf _startY 0)
        (setf _idx 0)
        (block jbreak (loop while (< _idx (length _tokens)) do
                (block jcontinue
            (setf _tok (aref _tokens (prog1 _idx (setf _idx (JR.i32 (+ _idx 1))))))
            (setf _cmd (JR.charAt _tok 0))
            (if (or (= _cmd (char-code #\M)) (= _cmd (char-code #\m)))
                (progn
                (setf _x (jm_toFixed_1 _fixedPoint (Double.jm_parseDouble_1 (aref _tokens (prog1 _idx (setf _idx (JR.i32 (+ _idx 1))))))))
                (setf _y (jm_toFixed_1 _fixedPoint (Double.jm_parseDouble_1 (aref _tokens (prog1 _idx (setf _idx (JR.i32 (+ _idx 1))))))))
                (if (= _cmd (char-code #\m))
                    (progn
                    (setf _x (JR.i32 (+ _x _curX)))
                    (setf _y (JR.i32 (+ _y _curY)))))
                (setf _curX _x)
                (setf _curY _y)
                (setf _startX _x)
                (setf _startY _y)
                (setf (aref _outX (aref _count 0)) _curX)
                (setf (aref _outY (aref _count 0)) _curY)
                (setf (aref _count 0) (JR.i32 (+ (aref _count 0) 1))))
                (if (or (= _cmd (char-code #\L)) (= _cmd (char-code #\l)))
                (progn
                (setf _x (jm_toFixed_1 _fixedPoint (Double.jm_parseDouble_1 (aref _tokens (prog1 _idx (setf _idx (JR.i32 (+ _idx 1))))))))
                (setf _y (jm_toFixed_1 _fixedPoint (Double.jm_parseDouble_1 (aref _tokens (prog1 _idx (setf _idx (JR.i32 (+ _idx 1))))))))
                (if (= _cmd (char-code #\l))
                    (progn
                    (setf _x (JR.i32 (+ _x _curX)))
                    (setf _y (JR.i32 (+ _y _curY)))))
                (setf _curX _x)
                (setf _curY _y)
                (setf (aref _outX (aref _count 0)) _curX)
                (setf (aref _outY (aref _count 0)) _curY)
                (setf (aref _count 0) (JR.i32 (+ (aref _count 0) 1))))
                (if (or (= _cmd (char-code #\V)) (= _cmd (char-code #\v)))
                (progn
                (setf _y (jm_toFixed_1 _fixedPoint (Double.jm_parseDouble_1 (aref _tokens (prog1 _idx (setf _idx (JR.i32 (+ _idx 1))))))))
                (if (= _cmd (char-code #\v))
                    (progn
                    (setf _y (JR.i32 (+ _y _curY)))))
                (setf _curY _y)
                (setf (aref _outX (aref _count 0)) _curX)
                (setf (aref _outY (aref _count 0)) _curY)
                (setf (aref _count 0) (JR.i32 (+ (aref _count 0) 1))))
                (if (or (= _cmd (char-code #\C)) (= _cmd (char-code #\c)))
                (progn
                (setf _x1 (jm_toFixed_1 _fixedPoint (Double.jm_parseDouble_1 (aref _tokens (prog1 _idx (setf _idx (JR.i32 (+ _idx 1))))))))
                (setf _y1 (jm_toFixed_1 _fixedPoint (Double.jm_parseDouble_1 (aref _tokens (prog1 _idx (setf _idx (JR.i32 (+ _idx 1))))))))
                (setf _x2 (jm_toFixed_1 _fixedPoint (Double.jm_parseDouble_1 (aref _tokens (prog1 _idx (setf _idx (JR.i32 (+ _idx 1))))))))
                (setf _y2 (jm_toFixed_1 _fixedPoint (Double.jm_parseDouble_1 (aref _tokens (prog1 _idx (setf _idx (JR.i32 (+ _idx 1))))))))
                (setf _x3 (jm_toFixed_1 _fixedPoint (Double.jm_parseDouble_1 (aref _tokens (prog1 _idx (setf _idx (JR.i32 (+ _idx 1))))))))
                (setf _y3 (jm_toFixed_1 _fixedPoint (Double.jm_parseDouble_1 (aref _tokens (prog1 _idx (setf _idx (JR.i32 (+ _idx 1))))))))
                (if (= _cmd (char-code #\c))
                    (progn
                    (setf _x1 (JR.i32 (+ _x1 _curX)))
                    (setf _y1 (JR.i32 (+ _y1 _curY)))
                    (setf _x2 (JR.i32 (+ _x2 _curX)))
                    (setf _y2 (JR.i32 (+ _y2 _curY)))
                    (setf _x3 (JR.i32 (+ _x3 _curX)))
                    (setf _y3 (JR.i32 (+ _y3 _curY)))))
                (jm_flattenCubicBezier_12 (PGUtil.jm_getInstance_0) _curX _curY _x1 _y1 _x2 _y2 _x3 _y3 _outX _outY _count _maxPoints)
                (setf _curX _x3)
                (setf _curY _y3))
                (if (or (= _cmd (char-code #\Z)) (= _cmd (char-code #\z)))
                (progn
                (setf _curX _startX)
                (setf _curY _startY)
                (setf (aref _outX (aref _count 0)) _curX)
                (setf (aref _outY (aref _count 0)) _curY)
                (setf (aref _count 0) (JR.i32 (+ (aref _count 0) 1)))))))))
            (block jbreak (loop while (and (< _idx (length _tokens)) (not (PathParser.jm_isCommand_1 (aref _tokens _idx)))) do
                    (block jcontinue
                (if (or (or (or (= _cmd (char-code #\M)) (= _cmd (char-code #\m))) (= _cmd (char-code #\L))) (= _cmd (char-code #\l)))
                    (progn
                    (setf _x (jm_toFixed_1 _fixedPoint (Double.jm_parseDouble_1 (aref _tokens (prog1 _idx (setf _idx (JR.i32 (+ _idx 1))))))))
                    (setf _y (jm_toFixed_1 _fixedPoint (Double.jm_parseDouble_1 (aref _tokens (prog1 _idx (setf _idx (JR.i32 (+ _idx 1))))))))
                    (if (or (= _cmd (char-code #\m)) (= _cmd (char-code #\l)))
                        (progn
                        (setf _x (JR.i32 (+ _x _curX)))
                        (setf _y (JR.i32 (+ _y _curY)))))
                    (setf _curX _x)
                    (setf _curY _y)
                    (setf (aref _outX (aref _count 0)) _curX)
                    (setf (aref _outY (aref _count 0)) _curY)
                    (setf (aref _count 0) (JR.i32 (+ (aref _count 0) 1))))
                    (if (or (= _cmd (char-code #\V)) (= _cmd (char-code #\v)))
                    (progn
                    (setf _y (jm_toFixed_1 _fixedPoint (Double.jm_parseDouble_1 (aref _tokens (prog1 _idx (setf _idx (JR.i32 (+ _idx 1))))))))
                    (if (= _cmd (char-code #\v))
                        (progn
                        (setf _y (JR.i32 (+ _y _curY)))))
                    (setf _curY _y)
                    (setf (aref _outX (aref _count 0)) _curX)
                    (setf (aref _outY (aref _count 0)) _curY)
                    (setf (aref _count 0) (JR.i32 (+ (aref _count 0) 1))))))))))))
        (return-from jreturn (aref _count 0)))))

    
(defun PathParser.jm_isCommand_1 (_tok)
  (declare (ignorable _tok))
  (let (_c)
  (declare (ignorable _c))
    (block jreturn
        (setf _c (JR.charAt _tok 0))
        (return-from jreturn (>= (JR.indexOf "MmLlVvCcZz" _c) 0)))))


(JR.classPackage "PathParser" "org.allbinary.animation")

