;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.behavior.topview.placement

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PropsTileMapPlacementVisitor (TileMapPlacementVisitor)
  ((f_logUtil :initform nil)
   (f_randomFactory :initform nil)))

(defun PropsTileMapPlacementVisitor.jnew_0 ()
  (let ((this (make-instance 'PropsTileMapPlacementVisitor)))
    (PropsTileMapPlacementVisitor.jinit_0 this)
    this))

(defun PropsTileMapPlacementVisitor.jinit_0 (this)
  (JR.superInit "TileMapPlacementVisitor" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_randomFactory) (MyRandomFactory.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_visit_2) (defgeneric jm_visit_2 (this p1 p2)))
(defmethod jm_visit_2 ((this PropsTileMapPlacementVisitor) _lastMap _mapData)
  (declare (ignorable this _lastMap _mapData))
  (let (_layerIndex _tileLayer _mapArray _size _size2 _randomInt _index2 _index)
  (declare (ignorable _layerIndex _tileLayer _mapArray _size _size2 _randomInt _index2 _index))
    (block jreturn
        (setf _layerIndex 0)
        (setf _tileLayer (jm_getLayer_1 _lastMap _layerIndex))
        (setf _mapArray (jm_getMapArray_0 _tileLayer))
        (setf _size (length _mapData))
        (setf _size2 (length (aref _mapData 0)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (progn
                (setf _index2 0)
                (block jbreak (loop while (< _index2 _size2) do
                    (block jcontinue
                (if (eq (aref (aref _mapArray _index) _index2) 14)
                    (progn
                    nil)
                    (progn
                    (jm_visit2_4 this _mapArray _mapData _index _index2)))
                (if (= (rem _index 7) 0)
                    (progn
                    (if (eq (aref (aref _mapArray _index) _index2) 19)
                        (progn
                        (setf _randomInt (jm_getAbsoluteNextIntAllowZero_1 (slot-value this 'f_randomFactory) 3))
                        (if (= _randomInt 0)
                            (progn
                            (setf (aref (aref _mapData _index) _index2) 1))
                            (if (= _randomInt 1)
                            (progn
                            (setf (aref (aref _mapData _index) _index2) 81))
                            (if (= _randomInt 2)
                            (progn
                            (setf (aref (aref _mapData _index) _index2) 97))))))
                        (if (eq (aref (aref _mapArray _index) _index2) 17)
                        (progn
                        (setf _randomInt (jm_getAbsoluteNextIntAllowZero_1 (slot-value this 'f_randomFactory) 3))
                        (if (= _randomInt 0)
                            (progn
                            (setf (aref (aref _mapData _index) _index2) 17))
                            (if (= _randomInt 1)
                            (progn
                            (setf (aref (aref _mapData _index) _index2) 81))
                            (if (= _randomInt 2)
                            (progn
                            (setf (aref (aref _mapData _index) _index2) 97))))))))))
                (if (= (rem _index2 7) 0)
                    (progn
                    (if (eq (aref (aref _mapArray _index) _index2) 34)
                        (progn
                        (setf _randomInt (jm_getAbsoluteNextIntAllowZero_1 (slot-value this 'f_randomFactory) 4))
                        (if (= _randomInt 0)
                            (progn
                            (setf (aref (aref _mapData _index) _index2) 33))
                            (if (= _randomInt 1)
                            (progn
                            (setf (aref (aref _mapData _index) _index2) 65))
                            (if (= _randomInt 2)
                            (progn
                            (setf (aref (aref _mapData _index) _index2) 81))
                            (if (= _randomInt 3)
                            (progn
                            (setf (aref (aref _mapData _index) _index2) 97)))))))))))
                    (setf _index2 (JR.i32 (+ _index2 1)))))))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_visit2_4) (defgeneric jm_visit2_4 (this p1 p2 p3 p4)))
(defmethod jm_visit2_4 ((this PropsTileMapPlacementVisitor) _mapArray _mapData _index _index2)
  (declare (ignorable this _mapArray _mapData _index _index2))
  (let (_commonStrings _countX _countY _index3 _index6 _index5 _x _y _index4)
  (declare (ignorable _commonStrings _countX _countY _index3 _index6 _index5 _x _y _index4))
    (block jreturn
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (setf _countX 0)
        (setf _countY 0)
        (setf _index3 (JR.i32 (- _index 1)))
        (progn
            (setf _index4 (JR.i32 (- _index2 1)))
            (block jbreak (loop while (> _index4 0) do
                (block jcontinue
            (setf _index3 (JR.i32 (- _index3 1)))
            (if (or (< _index3 0) (< _index4 0))
                (progn
                (return-from jreturn)))
            (if (or (not (eq (aref (aref _mapArray _index3) _index4) 14)) (not (eq (aref (aref _mapData _index3) _index4) 0)))
                (progn
                (if (and (> _countX 10) (> _countY 10))
                    (progn
                    (progn
                        (setf _index5 (JR.i32 (+ _index3 1)))
                        (block jbreak (loop while (< _index5 (JR.i32 (- _index 1))) do
                            (block jcontinue
                        (progn
                            (setf _index6 (JR.i32 (+ _index4 1)))
                            (block jbreak (loop while (< _index6 (JR.i32 (- _index2 1))) do
                                (block jcontinue
                            (if (or (not (eq (aref (aref _mapArray _index5) _index6) 14)) (not (eq (aref (aref _mapData _index5) _index6) 0)))
                                (progn
                                (return-from jreturn))))
                                (setf _index6 (JR.i32 (+ _index6 1)))))))
                            (setf _index5 (JR.i32 (+ _index5 1))))))
                    (setf _x (JR.i32 (- _index (JR.idiv _countX 2))))
                    (setf _y (JR.i32 (- _index2 (JR.idiv _countY 2))))
                    (if (and (and (and (>= _x 0) (>= _y 0)) (< _x (length _mapData))) (< _y (length (aref _mapData 0))))
                        (progn
                        nil))))
                (return-from jreturn)))
            (setf _countY (JR.i32 (+ _countY 1)))
            (setf _countX (JR.i32 (+ _countX 1))))
                (setf _index4 (JR.i32 (- _index4 1)))))))))
(JR.inheritStatics "PropsTileMapPlacementVisitor" "TileMapPlacementVisitor")


(JR.classPackage "PropsTileMapPlacementVisitor" "org.allbinary.game.behavior.topview.placement")

