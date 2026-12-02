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

(defclass AllAnimationsEverywhereTileMapPlacementVisitor (TileMapPlacementVisitor)
  ())

(defun AllAnimationsEverywhereTileMapPlacementVisitor.jnew_0 ()
  (let ((this (make-instance 'AllAnimationsEverywhereTileMapPlacementVisitor)))
    (AllAnimationsEverywhereTileMapPlacementVisitor.jinit_0 this)
    this))

(defun AllAnimationsEverywhereTileMapPlacementVisitor.jinit_0 (this)
  (JR.superInit "TileMapPlacementVisitor" 0 this)
  this)

    
(unless (fboundp 'jm_visit_2) (defgeneric jm_visit_2 (this p1 p2)))
(defmethod jm_visit_2 ((this AllAnimationsEverywhereTileMapPlacementVisitor) _lastMap _mapData)
  (declare (ignorable this _lastMap _mapData))
  (let (_size _size2 _index2 _index)
  (declare (ignorable _size _size2 _index2 _index))
    (block jreturn
        (setf _size (length _mapData))
        (setf _size2 (JR.i32 (- (length (aref _mapData 0)) 7)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (progn
                (setf _index2 0)
                (block jbreak (loop while (< _index2 _size2) do
                    (block jcontinue
                (setf (aref (aref _mapData _index) _index2) 1)
                (setf (aref (aref _mapData _index) (JR.i32 (+ _index2 1))) 17)
                (setf (aref (aref _mapData _index) (JR.i32 (+ _index2 2))) 33)
                (setf (aref (aref _mapData _index) (JR.i32 (+ _index2 3))) 49)
                (setf (aref (aref _mapData _index) (JR.i32 (+ _index2 4))) 65)
                (setf (aref (aref _mapData _index) (JR.i32 (+ _index2 5))) 81)
                (setf (aref (aref _mapData _index) (JR.i32 (+ _index2 6))) 97))
                    (setf _index2 (JR.i32 (+ _index2 7)))))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "AllAnimationsEverywhereTileMapPlacementVisitor" "TileMapPlacementVisitor")


(JR.classPackage "AllAnimationsEverywhereTileMapPlacementVisitor" "org.allbinary.game.behavior.topview.placement")

