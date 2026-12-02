;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.graphics.geography.map

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GeographicMapCellPositionTrackingCompositeInterface (JObject)
  ())

(defun GeographicMapCellPositionTrackingCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionTrackingCompositeInterface)))
    (GeographicMapCellPositionTrackingCompositeInterface.jinit_0 this)
    this))

(defun GeographicMapCellPositionTrackingCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getGeographicMapCellPositionTracking_0) (defgeneric jm_getGeographicMapCellPositionTracking_0 (this)))
(defmethod jm_getGeographicMapCellPositionTracking_0 ((this GeographicMapCellPositionTrackingCompositeInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getGeographicMapCellPositionTracking")))


(JR.classPackage "GeographicMapCellPositionTrackingCompositeInterface" "org.allbinary.media.graphics.geography.map")

