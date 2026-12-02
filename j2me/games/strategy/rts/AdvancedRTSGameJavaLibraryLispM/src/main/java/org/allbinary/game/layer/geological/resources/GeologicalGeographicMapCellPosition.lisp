;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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

(defclass GeologicalGeographicMapCellPosition (GeographicMapCellPosition)
  ((f_geologicalResource :initform nil)))

    
(defun GeologicalGeographicMapCellPosition.jnew_7 (_column _row _columns _rows _width _height _geologicalResource)
  (declare (ignorable _column _row _columns _rows _width _height _geologicalResource))
  (let ((this (make-instance 'GeologicalGeographicMapCellPosition)))
    (GeologicalGeographicMapCellPosition.jinit_7 this _column _row _columns _rows _width _height _geologicalResource)
    this))

(defun GeologicalGeographicMapCellPosition.jinit_7 (this _column _row _columns _rows _width _height _geologicalResource)
  (declare (ignorable this _column _row _columns _rows _width _height _geologicalResource))
  (let ()
    (block jreturn
        (progn (JR.superInit "GeographicMapCellPosition" 6 this _column _row _columns _rows _width _height)
     nil)
        (setf (slot-value this 'f_geologicalResource) _geologicalResource)))
  this)

    
(unless (fboundp 'jm_getGeologicalResource_0) (defgeneric jm_getGeologicalResource_0 (this)))
(defmethod jm_getGeologicalResource_0 ((this GeologicalGeographicMapCellPosition))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_geologicalResource)))))
(JR.inheritStatics "GeologicalGeographicMapCellPosition" "GeographicMapCellPosition")


(JR.classPackage "GeologicalGeographicMapCellPosition" "org.allbinary.game.layer.geological.resources")

