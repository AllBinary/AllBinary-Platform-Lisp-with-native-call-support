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
;;;; package org.allbinary.media.graphics.geography.map

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass MultiGeographicMapBehavior (JObject)
  ())

(defun MultiGeographicMapBehavior.jnew_0 ()
  (let ((this (make-instance 'MultiGeographicMapBehavior)))
    (MultiGeographicMapBehavior.jinit_0 this)
    this))

(defun MultiGeographicMapBehavior.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getCellTypeAt_3) (defgeneric jm_getCellTypeAt_3 (this p1 p2 p3)))
(defmethod jm_getCellTypeAt_3 ((this MultiGeographicMapBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition))
  (let (_size _cellType _index)
  (declare (ignorable _size _cellType _index))
    (block jreturn
        (setf _size (length _geographicMapInterfaceArray))
        (setf _cellType (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE))
        (progn
            (setf _index _size)
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (setf _cellType (jm_getCellTypeAt_1 (aref _geographicMapInterfaceArray _index) _geographicMapCellPosition))
            (setf (aref _geographicMapCellTypeArray _index) _cellType)))))
        (return-from jreturn _geographicMapCellTypeArray))))


(JR.classPackage "MultiGeographicMapBehavior" "org.allbinary.media.graphics.geography.map")

