Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618611;
	b=IQealVWVsB/MKBDgH9TkZYyZtYAhzEnBn7NiF7zF6h0bxma0Xq6y8QXx7liASPnUPPQh
	 Qq5mJyQBduPhzf8i/sHKhLyErsom516sQ0MMG3tOUM1w/AKZADvMYAb48eWmMRq0byDfl
	 SkNzV7KCuH8OjDgypWq3JeqkeVJAlDsP5v8Iqt52hAU2ZKCcefdPoTC2v1dW+ZZXHYxRq
	 muoZJwLWSfakZvWw4ah4JlWAmscsC+2tBhjyaioValSTzi9K4PLgLev6qZ7NT/LSfRtsP
	 nOHxXDFqvWPvQRQOJ98lBx9ce9bdqdujP6H9Xlf37BNLI6NvDIkKa+/l26t1YITHjMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9W4Mp8xHQ6IIGWxUr4VngUP2s9wvZ97XDwIhqT8wnB4=;
	b=V9lSVAMNArxJNkIxgX71Og2GIUY5hn3Qjr3gCHlWkYIH/GJpYfzvaF0w6/dCPywOlPTm
	 qnLtQ+w3C4GEGcz/vDTnKzYgElCEZOK9ZlR2W5JCJqFXDKaq2ljcREfCaPsbGfYYjdPxU
	 08hApLaZjvsF0pWVBBlwhJ2psMN8uglqs40Zwu5G0j78l0DCStDN9+sAhFsqSmjOzvKXX
	 qVxdb7uc9QPqRWhek79H9uXR2/5/pLc3zxsP941006TeP1m94mEAfdVnhmuwrnake255+
	 JYGFPcIcAOg43fXQF/pcRv1FEp+NkzFjYD34YHxaqMTGO/jP/TTEAqDJcuiT3cJqJgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyes.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Yf/czoQF";
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56909606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56909606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyes.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yf/czoQF
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1abe80f8bso5544823a12.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798618611; x=1799223411; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9W4Mp8xHQ6IIGWxUr4VngUP2s9wvZ97XDwIhqT8wnB4=;
        b=Yf/czoQFBnzsIuM4Ewdx4hJSZuko4KakuNT3rMG66WUW/V/alEqq8TIogI+oB+kTvl
         SH9OpAaII8ld4oduL+TNac/Mb1I91VCgO3G3gxu/6qUZalMZuwek1SQHyaE5VXVj9Pvw
         PPxlVOELJXaHwiAeQXRTpE6DbOp+njfOUt8rc6U6bVv/t2QU5U7IJvHWjRjOZNZfuANh
         ILM+VbD6Ls7sSDlFlzyRHkSegdUzkajNwehx7bLyk80DmdOOT/MIz3uwGz3V+dFt18AA
         dxJbdVtuizFTz2Ep0YjN3ennAhckm2KjENtuj3LV1TRpV3K30o4/WcKXRq3D/Ejp9ClJ
         MBUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798618611; x=1799223411;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9W4Mp8xHQ6IIGWxUr4VngUP2s9wvZ97XDwIhqT8wnB4=;
        b=EiNBNLGpWcGToTiXHdP0N+myLnJPnTatnSgZmfP1rgGhdFFCq+Y9t4QEzmq+yTZ1Zm
         zQhgyqmHctaG1KTbvzrUb/sFUZGIHQnGE6Xaawz5avDP9xdDsu0GssEMS+Z45O5WyKIZ
         2JfyxBxBPh+5iaXx/Zbwv/LsdItW8p9XCSz21+ttK+jyKlneiANPsX8msCBrPa81Ehas
         v4GAi99RKjl56o6wgOqiOEcv1H4AzRZFkDiY2dhss/1QuNvzVwuKafTwO0KW+M/kQeYR
         x2L9mREFZU9AZPvmtZlp9943Fw1X2tkixrCfz54ZTlEbEHdT2ndpBx50dQrKx0asGYWp
         DrRg==
X-Gm-Message-State: AB4q+uEMBFzVF4uZIpMkytR8ByozX6Utl1MudyyHNGSNYZeLJxEpLJ7f
	mAqnRKR2sXcIid30H3JsRyDgSvr+6t10W3ilubfPOEFx75eTGUcUauBwrpZcbqhvb8vq1DRAXA=
	=
X-Received: from pgin31-n1.prod.google.com ([2002:a05:6a02:879f:10b0:ce4:1fa9:7391])
 (user=wyes job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:c902:b0:42e:1cc0:4542
 with SMTP id adf61e73a8af0-430e01b4f4cmr24419569637.53.1798618610446; Wed, 30
 Dec 2026 00:16:50 -0800 (PST)
Date: Wed, 30 Dec 2026 13:46:12 +0530
In-Reply-To: <20261230081613.661621-1-wyes@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230081613.661621-1-wyes@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230081613.661621-2-wyes@google.com>
Subject: [PATCH net 1/2] idpf: serialize RDMA vport aux device unplug with MTU events
From: Wyes Karny <wyes@google.com>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
	intel-wired-lan@lists.osuosl.org, jacob.e.keller@intel.com, 
	tatyana.e.nikolova@intel.com, jmoroni@google.com
Cc: netdev@vger.kernel.org, emil.s.tantilov@intel.com, 
	aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, joshua.a.hay@intel.com, 
	madhu.chittim@intel.com, brianvv@google.com, praan@google.com, 
	Wyes Karny <wyes@google.com>
Content-Type: text/plain; charset="UTF-8"

When the RDMA core auxiliary driver is removed, it calls
idpf_idc_vport_dev_ctrl(cdev_info, false), which unplugs and frees the
RDMA vport auxiliary devices and then clears vdev_info->adev.
vport->vdev_info itself is kept so that the vport auxiliary device can
be plugged again when the core driver comes back.

idpf_idc_vdev_mtu_event() shares no lock with that path. It only checks
vdev_info, calls device_lock(&vdev_info->adev->dev), and reloads
vdev_info->adev for device_unlock(). As a result, an MTU change:

 - after the RDMA core driver has been unbound dereferences a NULL adev,
 - racing with the unbind can lock an adev that has just been freed,
 - that sees adev become NULL after device_lock() jumps to the unlock
   label and dereferences NULL in device_unlock().

idpf_plug_vport_aux_dev() also publishes vdev_info->adev before the
auxiliary device is initialized and added.

Add adapter->vdev_lock, similar to adev_mutex in ice. Publish
vport->vdev_info and vdev_info->adev under it only after the auxiliary
device has been added, and clear them under it before the device is
unplugged. The unplug itself runs outside the lock, so the RDMA driver's
remove callback never runs under it. idpf_idc_vdev_mtu_event() holds the
lock while it delivers the event, and locks and unlocks a single cached
adev.

Because the vport auxiliary device is now published only after it has
been added, an MTU change while the RDMA driver probes it finds no device
to notify. Publishing it before auxiliary_device_add() is not an option:
the probe takes rtnl_lock (ib_register_device() ->
rdma_roce_rescan_device()) under device_lock(), and the MTU path waits
on device_lock() with rtnl_lock held. Instead, send
IIDC_RDMA_EVENT_AFTER_MTU_CHANGE once the device is published. irdma
ignores it if its MTU is already current.

The NULL dereference was found by code inspection and reproduced on a
v6.18-based kernel by unbinding the RDMA core driver from the PF and
then changing the MTU of the netdev backing the RDMA vport:

  echo idpf.8086.rdma.core.1 > /sys/bus/auxiliary/drivers/irdma.core/unbind
  ip link set dev <netdev> mtu 9000

  BUG: kernel NULL pointer dereference, address: 0000000000000098
  RIP: 0010:mutex_lock+0x13/0x20
  Call Trace:
   idpf_idc_vdev_mtu_event+0x49/0xb0
   idpf_change_mtu+0x3f/0xb0
   netif_set_mtu_ext+0x18a/0x280
   do_setlink+0x306/0x1000

With this change, the same sequence completes and re-binding irdma.core
plugs the vport auxiliary device again. The change was also tested on
that kernel with lockdep enabled, by repeatedly unbinding and re-binding
the RDMA core driver while changing the MTU in a loop. No lockdep
reports were seen, and irdma picked up an MTU change made while it was
probing. The races beyond the sequential case were reported by the
Sashiko AI review tool.

Fixes: ed6e1c8796a4 ("idpf: implement IDC vport aux driver MTU change handler")
Signed-off-by: Wyes Karny <wyes@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf.h      |  8 +-
 drivers/net/ethernet/intel/idpf/idpf_idc.c  | 92 +++++++++++++++------
 drivers/net/ethernet/intel/idpf/idpf_lib.c  |  6 +-
 drivers/net/ethernet/intel/idpf/idpf_main.c |  2 +
 4 files changed, 77 insertions(+), 31 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf.h b/drivers/net/ethernet/intel/idpf/idpf.h
index c2631ac35a8b..0efd3b2e7a06 100644
--- a/drivers/net/ethernet/intel/idpf/idpf.h
+++ b/drivers/net/ethernet/intel/idpf/idpf.h
@@ -686,6 +686,9 @@ struct idpf_edt_caps_ilog2 {
  * @vector_lock: Lock to protect vector distribution
  * @queue_lock: Lock to protect queue distribution
  * @vc_buf_lock: Lock to protect virtchnl buffer
+ * @vdev_lock: Lock to protect the vports' RDMA auxiliary devices
+ *	       (vport->vdev_info and vdev_info->adev) against concurrent
+ *	       plug/unplug and event delivery
  * @ptp: Storage for PTP-related data
  */
 struct idpf_adapter {
@@ -752,6 +755,7 @@ struct idpf_adapter {
 	struct mutex vector_lock;
 	struct mutex queue_lock;
 	struct mutex vc_buf_lock;
+	struct mutex vdev_lock;
 
 	struct idpf_ptp *ptp;
 };
@@ -1024,9 +1028,9 @@ int idpf_idc_init(struct idpf_adapter *adapter);
 int idpf_idc_init_aux_core_dev(struct idpf_adapter *adapter,
 			       enum iidc_function_type ftype);
 void idpf_idc_deinit_core_aux_device(struct idpf_adapter *adapter);
-void idpf_idc_deinit_vport_aux_device(struct iidc_rdma_vport_dev_info *vdev_info);
+void idpf_idc_deinit_vport_aux_device(struct idpf_vport *vport);
 void idpf_idc_issue_reset_event(struct iidc_rdma_core_dev_info *cdev_info);
-void idpf_idc_vdev_mtu_event(struct iidc_rdma_vport_dev_info *vdev_info,
+void idpf_idc_vdev_mtu_event(struct idpf_vport *vport,
 			     enum iidc_rdma_event_type event_type);
 
 int idpf_add_del_fsteer_filters(struct idpf_adapter *adapter,
diff --git a/drivers/net/ethernet/intel/idpf/idpf_idc.c b/drivers/net/ethernet/intel/idpf/idpf_idc.c
index b6cd1c25ae5d..9171cd168f6c 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_idc.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_idc.c
@@ -58,6 +58,7 @@ static int idpf_plug_vport_aux_dev(struct iidc_rdma_core_dev_info *cdev_info,
 	struct iidc_rdma_vport_auxiliary_dev *iadev;
 	char name[IDPF_IDC_MAX_ADEV_NAME_LEN];
 	struct auxiliary_device *adev;
+	struct idpf_adapter *adapter;
 	int ret;
 
 	iadev = kzalloc_obj(*iadev);
@@ -65,7 +66,6 @@ static int idpf_plug_vport_aux_dev(struct iidc_rdma_core_dev_info *cdev_info,
 		return -ENOMEM;
 
 	adev = &iadev->adev;
-	vdev_info->adev = &iadev->adev;
 	iadev->vdev_info = vdev_info;
 
 	ret = ida_alloc(&idpf_idc_ida, GFP_KERNEL);
@@ -87,17 +87,20 @@ static int idpf_plug_vport_aux_dev(struct iidc_rdma_core_dev_info *cdev_info,
 	if (ret)
 		goto err_aux_dev_add;
 
+	adapter = pci_get_drvdata(cdev_info->pdev);
+	mutex_lock(&adapter->vdev_lock);
+	vdev_info->adev = adev;
+	mutex_unlock(&adapter->vdev_lock);
+
 	return 0;
 
 err_aux_dev_add:
 	ida_free(&idpf_idc_ida, adev->id);
-	vdev_info->adev = NULL;
 	auxiliary_device_uninit(adev);
 	return ret;
 err_aux_dev_init:
 	ida_free(&idpf_idc_ida, adev->id);
 err_ida_alloc:
-	vdev_info->adev = NULL;
 	kfree(iadev);
 
 	return ret;
@@ -123,56 +126,66 @@ static int idpf_idc_init_aux_vport_dev(struct idpf_vport *vport)
 	if (!(le16_to_cpu(vport_msg->vport_flags) & VIRTCHNL2_VPORT_ENABLE_RDMA))
 		return 0;
 
-	vport->vdev_info = kzalloc_obj(*vdev_info);
-	if (!vport->vdev_info)
+	vdev_info = kzalloc_obj(*vdev_info);
+	if (!vdev_info)
 		return -ENOMEM;
 
 	cdev_info = vport->adapter->cdev_info;
 
-	vdev_info = vport->vdev_info;
 	vdev_info->vport_id = vport->vport_id;
 	vdev_info->netdev = vport->netdev;
 	vdev_info->core_adev = cdev_info->adev;
 
 	err = idpf_plug_vport_aux_dev(cdev_info, vdev_info);
 	if (err) {
-		vport->vdev_info = NULL;
 		kfree(vdev_info);
 		return err;
 	}
 
+	mutex_lock(&adapter->vdev_lock);
+	vport->vdev_info = vdev_info;
+	mutex_unlock(&adapter->vdev_lock);
+
 	return 0;
 }
 
 /**
  * idpf_idc_vdev_mtu_event - Function to handle IDC vport mtu change events
- * @vdev_info: IDC vport device info pointer
+ * @vport: virtual port data struct
  * @event_type: type of event to pass to handler
  */
-void idpf_idc_vdev_mtu_event(struct iidc_rdma_vport_dev_info *vdev_info,
+void idpf_idc_vdev_mtu_event(struct idpf_vport *vport,
 			     enum iidc_rdma_event_type event_type)
 {
 	struct iidc_rdma_vport_auxiliary_drv *iadrv;
+	struct idpf_adapter *adapter = vport->adapter;
+	struct iidc_rdma_vport_dev_info *vdev_info;
 	struct iidc_rdma_event event = { };
 	struct auxiliary_device *adev;
 
-	if (!vdev_info)
-		/* RDMA is not enabled */
-		return;
-
 	set_bit(event_type, event.type);
 
-	device_lock(&vdev_info->adev->dev);
-	adev = vdev_info->adev;
-	if (!adev || !adev->dev.driver)
+	/* vdev_lock keeps the vport auxiliary device from being unplugged
+	 * and freed while the event is delivered.
+	 */
+	mutex_lock(&adapter->vdev_lock);
+	vdev_info = vport->vdev_info;
+	/* RDMA is not enabled, or the vport auxiliary device is unplugged */
+	if (!vdev_info || !vdev_info->adev)
 		goto unlock;
-	iadrv = container_of(adev->dev.driver,
-			     struct iidc_rdma_vport_auxiliary_drv,
-			     adrv.driver);
-	if (iadrv->event_handler)
-		iadrv->event_handler(vdev_info, &event);
+
+	adev = vdev_info->adev;
+	device_lock(&adev->dev);
+	if (adev->dev.driver) {
+		iadrv = container_of(adev->dev.driver,
+				     struct iidc_rdma_vport_auxiliary_drv,
+				     adrv.driver);
+		if (iadrv->event_handler)
+			iadrv->event_handler(vdev_info, &event);
+	}
+	device_unlock(&adev->dev);
 unlock:
-	device_unlock(&vdev_info->adev->dev);
+	mutex_unlock(&adapter->vdev_lock);
 }
 
 /**
@@ -312,6 +325,15 @@ static int idpf_idc_vport_dev_up(struct idpf_adapter *adapter)
 		else
 			err = idpf_plug_vport_aux_dev(vport->adapter->cdev_info,
 						      vport->vdev_info);
+
+		/* The vport auxiliary device is published only after it has
+		 * been added, so an MTU change during the RDMA driver's probe
+		 * found no device to notify. Let the RDMA driver resync its
+		 * MTU now; it ignores the event if its MTU is already current.
+		 */
+		if (!err)
+			idpf_idc_vdev_mtu_event(vport,
+						IIDC_RDMA_EVENT_AFTER_MTU_CHANGE);
 	}
 
 	return err;
@@ -327,12 +349,17 @@ static void idpf_idc_vport_dev_down(struct idpf_adapter *adapter)
 
 	for (i = 0; i < adapter->num_alloc_vports; i++) {
 		struct idpf_vport *vport = adapter->vports[i];
+		struct auxiliary_device *adev;
 
 		if (!vport || !vport->vdev_info)
 			continue;
 
-		idpf_unplug_aux_dev(vport->vdev_info->adev);
+		mutex_lock(&adapter->vdev_lock);
+		adev = vport->vdev_info->adev;
 		vport->vdev_info->adev = NULL;
+		mutex_unlock(&adapter->vdev_lock);
+
+		idpf_unplug_aux_dev(adev);
 	}
 }
 
@@ -509,14 +536,27 @@ void idpf_idc_deinit_core_aux_device(struct idpf_adapter *adapter)
 
 /**
  * idpf_idc_deinit_vport_aux_device - de-initialize Auxiliary Device(s)
- * @vdev_info: IDC vport device info pointer
+ * @vport: virtual port data struct
  */
-void idpf_idc_deinit_vport_aux_device(struct iidc_rdma_vport_dev_info *vdev_info)
+void idpf_idc_deinit_vport_aux_device(struct idpf_vport *vport)
 {
+	struct idpf_adapter *adapter = vport->adapter;
+	struct iidc_rdma_vport_dev_info *vdev_info;
+	struct auxiliary_device *adev = NULL;
+
+	mutex_lock(&adapter->vdev_lock);
+	vdev_info = vport->vdev_info;
+	vport->vdev_info = NULL;
+	if (vdev_info) {
+		adev = vdev_info->adev;
+		vdev_info->adev = NULL;
+	}
+	mutex_unlock(&adapter->vdev_lock);
+
 	if (!vdev_info)
 		return;
 
-	idpf_unplug_aux_dev(vdev_info->adev);
+	idpf_unplug_aux_dev(adev);
 
 	kfree(vdev_info);
 }
diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index bf59d63bb7ec..0e9b63bc9fc9 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1146,7 +1146,7 @@ static void idpf_vport_dealloc(struct idpf_vport *vport)
 	struct idpf_adapter *adapter = vport->adapter;
 	unsigned int i = vport->idx;
 
-	idpf_idc_deinit_vport_aux_device(vport->vdev_info);
+	idpf_idc_deinit_vport_aux_device(vport);
 
 	idpf_deinit_mac_addr(vport);
 
@@ -2080,7 +2080,7 @@ int idpf_initiate_soft_reset(struct idpf_vport *vport,
 		idpf_vport_calc_num_q_desc(new_vport, new_rsrc);
 		break;
 	case IDPF_SR_MTU_CHANGE:
-		idpf_idc_vdev_mtu_event(vport->vdev_info,
+		idpf_idc_vdev_mtu_event(vport,
 					IIDC_RDMA_EVENT_BEFORE_MTU_CHANGE);
 		break;
 	case IDPF_SR_RSC_CHANGE:
@@ -2148,7 +2148,7 @@ int idpf_initiate_soft_reset(struct idpf_vport *vport,
 	kfree(new_vport);
 
 	if (reset_cause == IDPF_SR_MTU_CHANGE)
-		idpf_idc_vdev_mtu_event(vport->vdev_info,
+		idpf_idc_vdev_mtu_event(vport,
 					IIDC_RDMA_EVENT_AFTER_MTU_CHANGE);
 
 	return err;
diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/ethernet/intel/idpf/idpf_main.c
index 21be83dc82b1..092a5ccbfa73 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_main.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
@@ -180,6 +180,7 @@ static void idpf_remove(struct pci_dev *pdev)
 	mutex_destroy(&adapter->vector_lock);
 	mutex_destroy(&adapter->queue_lock);
 	mutex_destroy(&adapter->vc_buf_lock);
+	mutex_destroy(&adapter->vdev_lock);
 
 	idpf_decfg_device(adapter);
 	pci_set_drvdata(pdev, NULL);
@@ -349,6 +350,7 @@ static int idpf_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	mutex_init(&adapter->vector_lock);
 	mutex_init(&adapter->queue_lock);
 	mutex_init(&adapter->vc_buf_lock);
+	mutex_init(&adapter->vdev_lock);
 
 	INIT_DELAYED_WORK(&adapter->init_task, idpf_init_task);
 	INIT_DELAYED_WORK(&adapter->serv_task, idpf_service_task);
-- 
2.98.0.rc2.307.g244b56dba8-goog

