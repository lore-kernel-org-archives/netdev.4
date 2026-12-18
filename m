Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564529;
	b=ygJ2mYaYWniOc1qIycVHVpgiUSATPSw3sZMtH7iauNoW2kE/gzo9ADbyQIpMj1+u90+X
	 u8UxLzb6IztuJQopTgAAAPOlQ8GQQgPO9Xi9jeLmOeq8CwI+HtpQO45/AZiajEF7DTUaz
	 1et1HpA3EeWjcPARVa5U6K+Nsyn/2sq5zcqvlS4MyMUusRmxRVbdnEbxl01C9G6SpRAKk
	 /JlAnZMJzTqj3VXGwlyZAiqSQjBDOgOD72rXeX41Y3rVuGLTQ5YP5Aor1dxFcskPVFmuZ
	 N5yTI2FcXblldVMc6I7wzvLmAOGaaI0az3lSynDQlOc1lcVq1SfoF8d4NzLFW25gXxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HHDTcmwJpc16hQaxgv3Bngf73+W/v4QBdDj/r0wuj2g=;
	b=MarxlVoRnHdXmVnfW3Qp99Ryf9PJqPu91fzMAV3qWzUAVIXBCyleqvtKFqjkEYDCu2sD
	 1I39bna3sFae1m8VmpsfHU5BO8F2v9A9O+MJo8G4CmpUE9LrNBhWTR6akuAO+OsIbt0Y5
	 vFiu0IsA2Y6/Ii0c7mUKPfccfYRmyulbV9HPX6i6xlTaieWYDdXD9mvYsqBGemNVHbXJ2
	 RyJyHC736IB++0njgh3WGN0VuAkA/x7Czi8IEFWaoiwKateACN+u/gXJNb0l0+NWr5Svr
	 w+/IbPvBxMTFRCjeoqpc2+RD4AkKUDXaU61K1TH3Lwr6Hgautf9bT3bmFaWUYpYzwpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZY7Q71eO;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713F9606A695
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 713F9606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZY7Q71eO
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso199307a12.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564528; x=1798169328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HHDTcmwJpc16hQaxgv3Bngf73+W/v4QBdDj/r0wuj2g=;
        b=ZY7Q71eOw0Wd9VdhWgpCo7Tt71E8NvoI3aruiWlitUn7u+jWwzq8Pgy3YVZHYvpjuX
         q64W+7wEjYUoAfc75rb4A9ChV1zoXI7w4iuOILnRFvNu66Rle5pFzavMrA6alasY2oDB
         ByBxxwOsti86lIoairu52SDLtiOLJ7rdfcZMEmP5K3aR8LV38yM4ag5deW4AC93DKGAf
         M0wOyTe4uX8QpKv53ce4flPe+RlrF05CPufP+T16Qd6BDP4CR4GCfyb969NOEcMM6HT5
         0QXR78t6w9MIQYExjgC0lF2R++L3+P4AtjyTbup08m6YHeegIkKwiHDsiav5E+66sy7p
         pCnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564528; x=1798169328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HHDTcmwJpc16hQaxgv3Bngf73+W/v4QBdDj/r0wuj2g=;
        b=wseJ6r3MdYKXR9wfVlu+AXoUX3CfP0NKEKiOJt55jZ5fTTj5C3Ep2H6w6OLTa31hrh
         XI2nOB+E4BIlDOeIUhwGO0kEmLa5nSjbqbtlv0rcZCMgpDxmr3HRfH45enM+Eqo2pGjO
         d1d8afZz1szl1lzR212SHxWlLF5SNp37CflM0iIIB96oZ3Pc8krRKU1t8hwljl9hKQQC
         izbH4ymhgzw7GjYra6G6A2UYq+Wb7fuh7cW7yqsqhD8e/ianZets5JNOd77rWbyzjMsN
         VRvMvYmgMT0PU/fXmgtEe3/W8V33GPQcXYAi7mwxo9XlS0b5r05c2yaTgzCZeVSj68+2
         8XeA==
X-Gm-Message-State: AB4q+uG9CXJ/Wq7Ugg1UtbextNCnsm+xXV+n4uILJ+pFtLHoWoseFxO5
	GVxzJSpLd56nang4Z3UOdxS5dexnu1k++1Rah2pZZv8m5cSiDytpyecEJiRHfH5KG8E=
X-Gm-Gg: AZFdTZdgF5fzeRSkMWbfd5AT/Chgyd7uKHjOZ8q03fky8j8iuP1YXyo70uFGDa2WIbb
	0IUIFv2J9NSvZAXrUXg1bKsmobA7T3rJeWTQrzgDV9avAWXoaICabZvfpQWSRocQ4vR/wXe5A2R
	dTGmogmVyMq81GbKe6uDe3UYOz6+o7BmHzQZhrkWkpQkfOdR1UfN8T3H1+vD+Xq7zvx+P6Cp+lr
	D3cmo44ZDWgZ6kj8VPa7XP+1MQpvqs3CKMY4Dwds8pI8SkxYPAjos70cpWBU3WhcVqNT0M4+PUh
	/wrqz6kjmZJteWCmdGi0NQ+zzf9N17bou6K3PdQJqrmunOYBoj3PognOdUedppCZlQgte6jrGo2
	EqRNUC0dTFTnqWhdid0kaiplMNbDXEm7HC7Jc/ZV971jba23lIbnfCn9mS5AhSmjmUvqteaZsK+
	dL66uLFjKzWM151DQvAX1Kx12v1UJRvB11vu6luyKxjbgFn+7enZu2tOmI0qkvg3XoLlMHfQeP5
	3DYjsXAN/lH2NaOot+hhtfSMYOfc5lNP8TcIkoGUVPXRMzdVtzF8Gj2osljHJrAsoo8z8bWiw0T
	dIj4CB462ClJ7OcvceN0AupjrMq+EVxPzB1b3qJiujSXID6V7v30I9ALnLKCN4BJpe+Sh1KA9sw
	Ec9dhGmkgHG14pGy5A/eXYahg7k3fIPHlFUPOHV2zSMH66bRB8dFJU6I1dFe5UQ==
X-Received: by 2002:a05:6402:32e:b0:6b7:834c:ebaf with SMTP id 4fb4d7f45d1cf-6ca9459ab62mr2637235a12.12.1797564527708;
        Thu, 17 Dec 2026 19:28:47 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2281186a12.23.2026.12.17.19.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:28:47 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netdev@vger.kernel.org,
	manishc@marvell.com,
	rahulv@marvell.com,
	GR-Linux-NIC-Dev@marvell.com
Cc: willemb@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH net-next v2 3/6] netxen_nic: inline P3 MMIO doorbell and status register accesses
Date: Fri, 18 Dec 2026 06:29:13 +0300
Message-ID: <20261218032916.44339-4-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218032916.44339-1-GermanAizek@yandex.ru>
References: <20261218032916.44339-1-GermanAizek@yandex.ru>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On P3 adapters (such as NX3031), netxen_nic_io_read_2M() and
netxen_nic_io_write_2M() are trivial wrappers around readl()/writel(),
yet NXRDIO()/NXWRIO() dispatched through adapter->io_read/io_write
indirect function pointers on every TX doorbell, RX buffer post, status
consumer update, and IRQ rearm.

Convert NXRDIO() and NXWRIO() into static inline helpers that call
readl()/writel() directly for P3 while preserving the indirect fallback
for P2.

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS) at 192.168.5.1 (6s):
  Before (Patch 2): PING avg 0.426 ms, RX1 620, RX4 613 Mbps
  After  (Patch 3): PING avg 0.411 ms (max 0.740 ms), TX4 935 Mbps

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../net/ethernet/qlogic/netxen/netxen_nic.h   | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
index 3d36d23df0c6..121c6a41ebaf 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
@@ -1688,10 +1688,21 @@ int nx_fw_cmd_set_phy(struct netxen_adapter *adapter, u32 reg, u32 val);
 	(adapter->crb_read(adapter, off))
 #define NXWR32(adapter, off, val) \
 	(adapter->crb_write(adapter, off, val))
-#define NXRDIO(adapter, addr) \
-	(adapter->io_read(adapter, addr))
-#define NXWRIO(adapter, addr, val) \
-	(adapter->io_write(adapter, addr, val))
+static inline u32 NXRDIO(struct netxen_adapter *adapter, void __iomem *addr)
+{
+	if (likely(NX_IS_REVISION_P3(adapter->ahw.revision_id)))
+		return readl(addr);
+	return adapter->io_read(adapter, addr);
+}
+
+static inline void NXWRIO(struct netxen_adapter *adapter, void __iomem *addr,
+			  u32 val)
+{
+	if (likely(NX_IS_REVISION_P3(adapter->ahw.revision_id)))
+		writel(val, addr);
+	else
+		adapter->io_write(adapter, addr, val);
+}
 
 int netxen_pcie_sem_lock(struct netxen_adapter *, int, u32);
 void netxen_pcie_sem_unlock(struct netxen_adapter *, int);
-- 
2.55.0

