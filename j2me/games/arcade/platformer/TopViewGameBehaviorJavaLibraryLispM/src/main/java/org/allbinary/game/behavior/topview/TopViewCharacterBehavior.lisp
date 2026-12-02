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
;;;; package org.allbinary.game.behavior.topview

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TopViewCharacterBehavior (JObject)
  ())

(defun TopViewCharacterBehavior.jnew_0 ()
  (let ((this (make-instance 'TopViewCharacterBehavior)))
    (TopViewCharacterBehavior.jinit_0 this)
    this))

(defun TopViewCharacterBehavior.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_terrainEvent_6) (defgeneric jm_terrainEvent_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_terrainEvent_6 ((this TopViewCharacterBehavior) _layer _direction _x _y _geographicMapInterfaceArray _geographicMapCellPosition)
  (declare (ignorable this _layer _direction _x _y _geographicMapInterfaceArray _geographicMapCellPosition))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_terrainMove_4) (defgeneric jm_terrainMove_4 (this p1 p2 p3 p4)))
(defmethod jm_terrainMove_4 ((this TopViewCharacterBehavior) _layer _geographicMapInterfaceArray _x _y)
  (declare (ignorable this _layer _geographicMapInterfaceArray _x _y))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_hasSolidBlock_2) (defgeneric jm_hasSolidBlock_2 (this p1 p2)))
(defmethod jm_hasSolidBlock_2 ((this TopViewCharacterBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray))
  (let (_size _basicTopViewGeographicMapCellTypeFactory _index)
  (declare (ignorable _size _basicTopViewGeographicMapCellTypeFactory _index))
    (block jreturn
        (setf _size (length _geographicMapInterfaceArray))
        (setf _basicTopViewGeographicMapCellTypeFactory nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _basicTopViewGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 (aref _geographicMapInterfaceArray _index)))
            (if (jm_isType_1 (slot-value _basicTopViewGeographicMapCellTypeFactory 'f_BLOCK_CELL_TYPE) (aref _geographicMapCellTypeArray _index))
                (progn
                (return-from jreturn t))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn nil))))


(JR.classPackage "TopViewCharacterBehavior" "org.allbinary.game.behavior.topview")

