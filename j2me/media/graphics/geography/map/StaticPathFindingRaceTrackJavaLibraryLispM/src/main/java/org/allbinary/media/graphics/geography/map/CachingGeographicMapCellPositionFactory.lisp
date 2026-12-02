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
;;;; package org.allbinary.media.graphics.geography.map

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass CachingGeographicMapCellPositionFactory (BasicGeographicMapCellPositionFactory)
  ())

    
(defun CachingGeographicMapCellPositionFactory.jnew_1 (_geographicMapInterface)
  (declare (ignorable _geographicMapInterface))
  (let ((this (make-instance 'CachingGeographicMapCellPositionFactory)))
    (CachingGeographicMapCellPositionFactory.jinit_1 this _geographicMapInterface)
    this))

(defun CachingGeographicMapCellPositionFactory.jinit_1 (this _geographicMapInterface)
  (declare (ignorable this _geographicMapInterface))
  (let ()
    (block jreturn
        (progn (JR.superInit "BasicGeographicMapCellPositionFactory" 1 this _geographicMapInterface) nil)))
  this)

    
(unless (fboundp 'jm_createInstance_4) (defgeneric jm_createInstance_4 (this p1 p2 p3 p4)))
(defmethod jm_createInstance_4 ((this CachingGeographicMapCellPositionFactory) _i_column _i_row _width _height)
  (declare (ignorable this _i_column _i_row _width _height))
  (let (_hashtable _cellPositionKey _cellPositionCanBeNull)
  (declare (ignorable _hashtable _cellPositionKey _cellPositionCanBeNull))
    (block jreturn
        (setf _hashtable (GeographicMapCellPositionFactory.jm_getHashtable_0))
        (setf _cellPositionKey (CellPosition.jm_toStringColRow_2 _i_column _i_row))
        (setf _cellPositionCanBeNull (jm_get_1 _hashtable _cellPositionKey))
        (if (null _cellPositionCanBeNull)
            (progn
            (setf _cellPositionCanBeNull (jm_getInstance_7 (slot-value this 'f_geographicMapCellPositionFactoryInterface) (slot-value this 'f_geographicMapInterface) _i_column _i_row (jm_getColumns_0 this) (jm_getRows_0 this) _width _height))
            (setf (aref (aref (slot-value this 'f_geographicMapCellPositionArray) _i_row) _i_column) _cellPositionCanBeNull)
            (jm_put_2 _hashtable _cellPositionKey _cellPositionCanBeNull)))
        (return-from jreturn _cellPositionCanBeNull))))
(JR.inheritStatics "CachingGeographicMapCellPositionFactory" "BasicGeographicMapCellPositionFactory")


(JR.classPackage "CachingGeographicMapCellPositionFactory" "org.allbinary.media.graphics.geography.map")

