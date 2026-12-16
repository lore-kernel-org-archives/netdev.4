Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416623;
	b=LN0rO5skYTaolyhcPA6Pq1vgbM845a0nlNsqyuHQVRz7Dpdsij+ty6oPvXr7JVu9bDiV
	 zaFJWbVJRsylINGaIHLOAZhsrwjIeEBKhrmWwvlivKOjDHvSLROoJs8Z6wX2bnTrD85VE
	 pEj5ULoV+HJZVtp7oTCBdmUZfdQV696qgvSIDeH+dl/avNTnLjOWVnMiX73z/yqj5EjGf
	 8lJ8lOd1sVuMrDUssOfDutUm3wQpHNWx+jp7c5y2glI0IkmgFCCMbuWq/cWn87cvA0fUM
	 Ar+m0fMvpdO7TW1b+v2Hk8gHX6UGAIE/cP5nIHyk317g/5+mA3uKjILqN1cRwe1K06A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+4PCGJsARzB0ik7y5OJZn4Nq3CvutcayGT7AyznqPvA=;
	b=15OnmnjYXSWja35kJKZiE4lCtYySsRsyBbIfpKqCO7CBcQ2QOawXgrBTQuw3Osm/JPho
	 M5XzFMT3zBC8vK/lbLVvk5ckDeIH1VhDZIxzFkp+JgJXvbT+Afg1uBjGpMv+zT60PV1h5
	 UvyPnZ9GR0DPtKceRb+FS4OO6yZjp5xZoy2QWw7udGpP4+Z25Cx+xtc3UkxexxSozx+8l
	 SGWtJNMAK5CWo+zHouPJRs9piRvrYxPVNPCRqTXwbAcWIm7NZNSIJ1vD/+QgwKdM+fTwl
	 CATuJpOZ7LKd2wVEZxz+ZqXb71hmckqQumnhHylaW7HBGQZsXqD+EkJKtuC/u/jCp6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aOJiIzRP;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AAF606A684
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53AAF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aOJiIzRP
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-560292e4c75so34960991cf.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416622; x=1798021422; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+4PCGJsARzB0ik7y5OJZn4Nq3CvutcayGT7AyznqPvA=;
        b=aOJiIzRPLbhqacKx+NcHwjZTbftdejZOTMQaM/FY8ngcebD95C7th+hBVGeMMaLYpQ
         anOodKzTGyvkgk5xqxiAVXRmlJkhFMtof0nWRGgQs2to4IZ+tYr14q++kYn8i117Y3N8
         3hJAp2055b4p5XRMkD0w2z3su+e9bViBlYFloQ2TouMZSGLOVLhIjz8Xxr8RwDAXusW/
         oQk6vnpKDAHPBbGObmeDEQYGL4AY8fj2h6qqo5RMKy5u3bM5fB9nq6Nx1+YeVL7hrQ9B
         MPtl53koHxkjpt634zfdOJW3GeXyTFB+XOGhfdkVqTNCRFq1A0AmmtM0IDJhmEbbj95c
         S2VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416622; x=1798021422;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+4PCGJsARzB0ik7y5OJZn4Nq3CvutcayGT7AyznqPvA=;
        b=a06fZVlNGjZi+lUIKr1DdIrqkmH9M4T6a54mZArve1cXPQRg7jn7cJUantgIC8bewZ
         H9DlmRvSdjOiUNMCjRfkY3PnPukNwRb34/fW3ievV/8EAlYCky/URfLZRPouWhwIuUYU
         ypYYBUx6w8Bp8sqPI2rmE5qOfreiH5AsPQ/02uhseEzqJoTKz4/9gLOq3A9aKIYYCyF3
         mfuLCd2WQ5Zf3tCGYYRMlQjoLSidbppEaRg/DdnjyQY3HFphjhVWuD4MwscKslVmJbyZ
         AusHyKdQ0ZAn1tEOhyQf5GioXcuWATd1J/Ednjk5+0yZUOrEeplPDfEDkCYtVU/8CT/I
         Hw1g==
X-Gm-Message-State: AB4q+uGrk2eHxSdT3uZpML56xlug0ij9MwkQIF+jwwSIC3fPRZz2Mnsj
	Tde7292xJPg2/QM7ZsLbgaRDiClsHOT7J4Jx1n+ECnK0C7+2ydaQaW4FMzF8ceNhX0SjtBdQqVx
	ZPg==
X-Received: from qtss12-n2.prod.google.com ([2002:a05:622a:a9cc:20b0:560:28e4:47dd])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:8d0c:b0:560:2f18:63bc
 with SMTP id d75a77b69052e-5603dd8d066mr30617201cf.16.1797416621927; Wed, 16
 Dec 2026 02:23:41 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:21 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-5-stani@google.com>
Subject: [PATCH iwl-next v2 04/14] idpf: psp: add psp offload initialization
From: Stan Iliev <stani@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Daniel Zahka <daniel.zahka@gmail.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add the PSP offload initialization:
- Introduce VIRTCHNL2_CAP_CRYPTO (bit 26 of the other capabilities)
  and request it in VIRTCHNL2_OP_GET_CAPS if CONFIG_INET_PSP is
  enabled.
- Add struct idpf_adapter_psp to struct idpf_adapter.
- Implement idpf_psp_init(), called from idpf_vc_core_init() on each
  core init, including after a hard reset. PSP is enabled if
  VIRTCHNL2_CAP_CRYPTO was granted, see idpf_is_psp_ena(). A failure
  disables PSP instead of failing the core init.
- Add the PSP device ops with idpf_psp_set_config(), and
  idpf_psp_register()/idpf_psp_unregister(). The PSP device is
  registered in a later patch, once all mandatory PSP device ops and the
  datapath are implemented. idpf_psp_set_config() only returns 0: the CP
  has no command to enable or disable the PSP RX processing, the HW
  decrypts the PSP packets whatever the configuration, so the RX
  datapath has to drop them while no PSP version is enabled.
- Build idpf_psp.c only with CONFIG_INET_PSP, with static inline stubs
  in idpf_psp.h otherwise.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/Makefile      |   2 +
 drivers/net/ethernet/intel/idpf/idpf.h        |  15 +++
 drivers/net/ethernet/intel/idpf/idpf_psp.c    | 106 ++++++++++++++++++
 drivers/net/ethernet/intel/idpf/idpf_psp.h    |  22 ++++
 .../net/ethernet/intel/idpf/idpf_psp_def.h    |  21 ++++
 .../net/ethernet/intel/idpf/idpf_virtchnl.c   |   7 ++
 include/linux/net/intel/virtchnl2.h           |   1 +
 7 files changed, 174 insertions(+)
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp.c
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp.h
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_def.h

diff --git a/drivers/net/ethernet/intel/idpf/Makefile b/drivers/net/ethernet/intel/idpf/Makefile
index 81b27a406747..3162ea913417 100644
--- a/drivers/net/ethernet/intel/idpf/Makefile
+++ b/drivers/net/ethernet/intel/idpf/Makefile
@@ -21,5 +21,7 @@ idpf-$(CONFIG_IDPF_SINGLEQ)	+= idpf_singleq_txrx.o
 idpf-$(CONFIG_PTP_1588_CLOCK)	+= idpf_ptp.o
 idpf-$(CONFIG_PTP_1588_CLOCK)	+= idpf_virtchnl_ptp.o
 
+idpf-$(CONFIG_INET_PSP)		+= idpf_psp.o
+
 idpf-y				+= xdp.o
 idpf-y				+= xsk.o
diff --git a/drivers/net/ethernet/intel/idpf/idpf.h b/drivers/net/ethernet/intel/idpf/idpf.h
index 7978ca56d1d5..772b8696230d 100644
--- a/drivers/net/ethernet/intel/idpf/idpf.h
+++ b/drivers/net/ethernet/intel/idpf/idpf.h
@@ -28,6 +28,7 @@ struct idpf_rss_data;
 #include <linux/net/intel/virtchnl2.h>
 
 #include "idpf_txrx.h"
+#include "idpf_psp_def.h"
 
 #define GETMAXVAL(num_bits)		GENMASK((num_bits) - 1, 0)
 
@@ -631,6 +632,7 @@ struct idpf_rdma_irq {
  * @req_vec_chunks: Requested vector chunk data
  * @mb_vector: Mailbox vector data
  * @irq_mb_handler: Handler for hard interrupt for mailbox
+ * @psp: PSP offload state, see idpf_psp_init()
  * @tx_timeout_count: Number of TX timeouts that have occurred
  * @avail_queues: Device given queue limits
  * @vports: Array to store vports created by the driver
@@ -689,6 +691,7 @@ struct idpf_adapter {
 	struct idpf_q_vector mb_vector;
 	irqreturn_t (*irq_mb_handler)(int irq, void *data);
 
+	struct idpf_adapter_psp psp;
 	u32 tx_timeout_count;
 	struct idpf_avail_queue_info avail_queues;
 	struct idpf_vport **vports;
@@ -767,6 +770,18 @@ static inline bool idpf_is_rdma_cap_ena(struct idpf_adapter *adapter)
 	return idpf_is_cap_ena(adapter, IDPF_OTHER_CAPS, VIRTCHNL2_CAP_RDMA);
 }
 
+/**
+ * idpf_is_psp_ena - Determine if PSP offload is enabled
+ * @adapter: private data struct
+ *
+ * Return: true if PSP offload was negotiated in the last core init, see
+ * idpf_psp_init(), false otherwise
+ */
+static inline bool idpf_is_psp_ena(const struct idpf_adapter *adapter)
+{
+	return IS_ENABLED(CONFIG_INET_PSP) && READ_ONCE(adapter->psp.enabled);
+}
+
 #define IDPF_CAP_RSS (\
 	VIRTCHNL2_FLOW_IPV4_TCP		|\
 	VIRTCHNL2_FLOW_IPV4_UDP		|\
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/ethernet/intel/idpf/idpf_psp.c
new file mode 100644
index 000000000000..16b5354b02c4
--- /dev/null
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
@@ -0,0 +1,106 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <net/psp.h>
+
+#include "idpf_psp.h"
+
+/**
+ * idpf_psp_init - Initialize PSP offload
+ * @adapter: private data struct
+ *
+ * Called on each core init, including after a hard reset: PSP offload is
+ * negotiated again, the CP may grant different capabilities. PSP offload uses
+ * the virtchnl2 crypto offload API: if VIRTCHNL2_CAP_CRYPTO was not granted or
+ * the negotiation fails, PSP stays disabled for the adapter instead of failing
+ * the core init, see idpf_is_psp_ena().
+ */
+void idpf_psp_init(struct idpf_adapter *adapter)
+{
+	struct idpf_adapter_psp *psp = &adapter->psp;
+	struct device *dev = &adapter->pdev->dev;
+
+	WRITE_ONCE(psp->enabled, false);
+
+	if (!idpf_is_cap_ena(adapter, IDPF_OTHER_CAPS, VIRTCHNL2_CAP_CRYPTO)) {
+		dev_notice(dev, "PSP disabled, crypto capability not granted\n");
+		return;
+	}
+
+	WRITE_ONCE(psp->enabled, true);
+}
+
+/**
+ * idpf_psp_set_config - Set the PSP device configuration
+ * @psd: PSP device
+ * @conf: new configuration
+ * @extack: netlink extended ack for error reporting
+ *
+ * The configuration is applied by the PSP core. The CP has no command to
+ * enable or disable the PSP RX processing: the HW decrypts the PSP packets
+ * whatever the configuration, so the RX datapath must drop them while no PSP
+ * version is enabled, instead of delivering them as plain UDP.
+ *
+ * Return: 0.
+ */
+static int idpf_psp_set_config(struct psp_dev *psd, struct psp_dev_config *conf,
+			       struct netlink_ext_ack *extack)
+{
+	return 0;
+}
+
+/* PSP device operations, see idpf_psp_register() */
+static struct psp_dev_ops idpf_psp_ops = {
+	.set_config	= idpf_psp_set_config,
+};
+
+/**
+ * idpf_psp_register - Register the PSP device
+ * @adapter: private data struct
+ *
+ * Register the PSP device of the first netdev if PSP offload was negotiated
+ * and the netdev is registered.
+ */
+void idpf_psp_register(struct idpf_adapter *adapter)
+{
+	struct device *dev = &adapter->pdev->dev;
+	struct psp_dev *psd;
+
+	if (!idpf_is_psp_ena(adapter) || adapter->psp.psp_dev)
+		return;
+
+	if (!adapter->max_vports || !adapter->netdevs[0] ||
+	    !test_bit(IDPF_VPORT_REG_NETDEV, adapter->vport_config[0]->flags))
+		return;
+
+	/* The driver only allocates and inserts PSP version 0 keys */
+	adapter->psp.caps.versions = BIT(PSP_VERSION_HDR0_AES_GCM_128);
+
+	psd = psp_dev_create(adapter->netdevs[0], &idpf_psp_ops,
+			     &adapter->psp.caps, NULL);
+	if (IS_ERR(psd)) {
+		dev_err(dev, "PSP failed to register: %pe\n", psd);
+		return;
+	}
+
+	adapter->psp.psp_dev = psd;
+	dev_info(dev, "PSP Netlink device registered successfully: id=%u\n",
+		 psd->id);
+}
+
+/**
+ * idpf_psp_unregister - Unregister the PSP device
+ * @adapter: private data struct
+ *
+ * The PSP core deletes the TX keys of all the associations, see
+ * idpf_psp_tx_key_del().
+ */
+void idpf_psp_unregister(struct idpf_adapter *adapter)
+{
+	struct psp_dev *psd = adapter->psp.psp_dev;
+
+	if (!psd)
+		return;
+
+	psp_dev_unregister(psd);
+	adapter->psp.psp_dev = NULL;
+}
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.h b/drivers/net/ethernet/intel/idpf/idpf_psp.h
new file mode 100644
index 000000000000..042f608ff483
--- /dev/null
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef _IDPF_PSP_H_
+#define _IDPF_PSP_H_
+
+#include "idpf.h"
+
+#if IS_ENABLED(CONFIG_INET_PSP)
+
+void idpf_psp_init(struct idpf_adapter *adapter);
+void idpf_psp_register(struct idpf_adapter *adapter);
+void idpf_psp_unregister(struct idpf_adapter *adapter);
+
+#else /* !CONFIG_INET_PSP */
+
+static inline void idpf_psp_init(struct idpf_adapter *adapter) { }
+static inline void idpf_psp_register(struct idpf_adapter *adapter) { }
+static inline void idpf_psp_unregister(struct idpf_adapter *adapter) { }
+
+#endif /* CONFIG_INET_PSP */
+
+#endif /* !_IDPF_PSP_H_ */
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
new file mode 100644
index 000000000000..2edb114784c1
--- /dev/null
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef _IDPF_PSP_DEF_H_
+#define _IDPF_PSP_DEF_H_
+
+#include <net/psp.h>
+
+/**
+ * struct idpf_adapter_psp - PSP offload state of an adapter
+ * @enabled: PSP was negotiated with the CP in the last core init, see
+ *	     idpf_is_psp_ena()
+ * @psp_dev: the PSP device, see idpf_psp_register()
+ * @caps: capabilities of @psp_dev
+ */
+struct idpf_adapter_psp {
+	bool enabled;
+	struct psp_dev *psp_dev;
+	struct psp_dev_caps caps;
+};
+
+#endif /* !_IDPF_PSP_DEF_H_ */
diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index f11751d7b063..68ca83c4bb43 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -9,6 +9,7 @@
 #include "idpf.h"
 #include "idpf_virtchnl.h"
 #include "idpf_ptp.h"
+#include "idpf_psp.h"
 
 /**
  * idpf_vid_to_vport - Translate vport id to vport pointer
@@ -584,6 +585,10 @@ static int idpf_send_get_caps_msg(struct idpf_adapter *adapter)
 			    VIRTCHNL2_CAP_PTP			|
 			    VIRTCHNL2_CAP_EDT);
 
+	/* PSP offload uses the virtchnl2 crypto offload API */
+	if (IS_ENABLED(CONFIG_INET_PSP))
+		caps.other_caps |= cpu_to_le64(VIRTCHNL2_CAP_CRYPTO);
+
 	err = idpf_send_mb_msg_stack(adapter, &xn_params, &caps);
 	if (err)
 		return err;
@@ -3182,6 +3187,8 @@ int idpf_vc_core_init(struct idpf_adapter *adapter)
 		goto intr_rel;
 	}
 
+	idpf_psp_init(adapter);
+
 	err = idpf_ptp_init(adapter);
 	if (err)
 		pci_err(adapter->pdev, "PTP init failed, err=%pe\n",
diff --git a/include/linux/net/intel/virtchnl2.h b/include/linux/net/intel/virtchnl2.h
index 80787197e7e2..926396e4410c 100644
--- a/include/linux/net/intel/virtchnl2.h
+++ b/include/linux/net/intel/virtchnl2.h
@@ -221,6 +221,7 @@ enum virtchnl2_cap_other {
 	/* Other capability 20 is reserved */
 	VIRTCHNL2_CAP_FLOW_STEER		= BIT_ULL(21),
 	VIRTCHNL2_CAP_LAN_MEMORY_REGIONS	= BIT_ULL(22),
+	VIRTCHNL2_CAP_CRYPTO			= BIT_ULL(26),
 
 	/* this must be the last capability */
 	VIRTCHNL2_CAP_OEM			= BIT_ULL(63),
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

