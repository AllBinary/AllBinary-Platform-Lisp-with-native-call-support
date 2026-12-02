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
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.geological.resources

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GeologicalGeographicMapCellPositionFactory (JObject)
  ((f_resourcePerMapCellType :initform nil)))

    
(defun GeologicalGeographicMapCellPositionFactory.jnew_1 (_resourcePerMapCellType)
  (declare (ignorable _resourcePerMapCellType))
  (let ((this (make-instance 'GeologicalGeographicMapCellPositionFactory)))
    (GeologicalGeographicMapCellPositionFactory.jinit_1 this _resourcePerMapCellType)
    this))

(defun GeologicalGeographicMapCellPositionFactory.jinit_1 (this _resourcePerMapCellType)
  (declare (ignorable this _resourcePerMapCellType))
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_resourcePerMapCellType) _resourcePerMapCellType)))
  this)

    
(unless (fboundp 'jm_getInstance_7) (defgeneric jm_getInstance_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_getInstance_7 ((this GeologicalGeographicMapCellPositionFactory) _geographicMapInterface _i_column _i_row _columns _rows _width _height)
  (declare (ignorable this _geographicMapInterface _i_column _i_row _columns _rows _width _height))
  (let (_tiledLayer _resources)
  (declare (ignorable _tiledLayer _resources))
    (block jreturn
        (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (setf _resources (JR.i32 (+ (aref (slot-value this 'f_resourcePerMapCellType) (jm_getCell_2 _tiledLayer _i_column _i_row)) (jm_getAbsoluteNextInt_1 (MyRandomFactory.jm_getInstance_0) 1000))))
        (return-from jreturn (GeologicalGeographicMapCellPosition.jnew_7 _i_column _i_row _columns _rows _width _height (GeologicalResource.jnew_1 _resources))))))
(JR.inheritStatics "GeologicalGeographicMapCellPositionFactory" "GeographicMapCellPositionFactoryInterface")


(JR.classPackage "GeologicalGeographicMapCellPositionFactory" "org.allbinary.game.layer.geological.resources")

