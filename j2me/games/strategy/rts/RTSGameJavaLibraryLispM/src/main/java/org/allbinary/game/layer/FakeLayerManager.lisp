;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass FakeLayerManager (AllBinaryGameLayerManager)
  ((f_geographicMapInterfaceArray :initform nil)
   (f_cachedGeographicMapCellTypes :initform nil)))

    
(defun FakeLayerManager.jnew_1 (_gameInfo)
  (declare (ignorable _gameInfo))
  (let ((this (make-instance 'FakeLayerManager)))
    (FakeLayerManager.jinit_1 this _gameInfo)
    this))

(defun FakeLayerManager.jinit_1 (this _gameInfo)
  (declare (ignorable this _gameInfo))
  (let ()
    (block jreturn
        (progn (JR.superInit "AllBinaryGameLayerManager" 3 this (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE) _gameInfo)
    (setf (slot-value this 'f_geographicMapInterfaceArray) (BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY))
    (setf (slot-value this 'f_cachedGeographicMapCellTypes) (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY)) nil)))
  this)

    
(unless (fboundp 'jm_getGeographicMapInterface_0) (defgeneric jm_getGeographicMapInterface_0 (this)))
(defmethod jm_getGeographicMapInterface_0 ((this FakeLayerManager))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_geographicMapInterfaceArray)))))

    
(unless (fboundp 'jm_setGeographicMapInterface_1) (defgeneric jm_setGeographicMapInterface_1 (this p1)))
(defmethod jm_setGeographicMapInterface_1 ((this FakeLayerManager) _geographicMapInterfaceArray)
  (declare (ignorable this _geographicMapInterfaceArray))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_geographicMapInterfaceArray) _geographicMapInterfaceArray)
        (setf (slot-value this 'f_cachedGeographicMapCellTypes) (JR.newArray nil (length (slot-value this 'f_geographicMapInterfaceArray)))))))

    
(unless (fboundp 'jm_geographicMapCellTypeArray_0) (defgeneric jm_geographicMapCellTypeArray_0 (this)))
(defmethod jm_geographicMapCellTypeArray_0 ((this FakeLayerManager))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_cachedGeographicMapCellTypes)))))
(JR.inheritStatics "FakeLayerManager" "AllBinaryGameLayerManager")
(JR.inheritStatics "FakeLayerManager" "GeographicMapCompositeInterface")


(JR.classPackage "FakeLayerManager" "org.allbinary.game.layer")

