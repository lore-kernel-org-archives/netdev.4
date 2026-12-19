Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711428;
	b=3P0pGVrXD9eEZanW9R+zR8aVBjwqp7sHFfMGERApntsSOCPTmaKp2GGRn2HMWIHSW0Sn
	 NAM356Xd+dRnzkserEMwH+eFHlYDmzE3X4/rPn5iJkXQRK5paJNjp2v/QSf7A+7A9B+BK
	 9my7WXAzjF4xLizmA5WlXcPSeqK+9wYqcN4jL/5hWuTD2e24Sc23EqDVIr1ouzivi+g6A
	 URYAPBXwgePgBi4r7RLLRjb+pf+SH3TXTDBPY+KeKZi6yrN0Zja9KwrzJqF/ZkmLWgP72
	 9JTKv+dvHh4A9vfNkYtLEEJzc7D8GNquQrJlSzwL9R8eueqNfsM3X0Ma82SgfhpOhVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g24WtGjrDwtAbT8uVgDBZBS1sLTLPgEDLY0Nz8GJPNg=;
	b=ssqOc9NvMAHou82hjngNelfJI6uBLGXu4lWKNiDGnYXL0foi179VhBSE9kPR8E3bVLos
	 hyNDGxvqY3mldwHdxg8ojUC0O5Cl1ltpFUpv016RK7TzYQXmF531LvMDpoxXEm6IfYgxP
	 tJ8wgJRlfwgAAMUw6GFfkDXSupiAPv8kLK8v1Htrol1/GoxTbIBlbLSrsXqtl27HnBqxm
	 3h1Vw/gYZa+fF7e6ad+WGZVEHubBg1O+TyF5Nm/SXWI7bJuO7XMrSOtUT5kxp/TB7aOi7
	 KXZ/djsmep8ckcn42TbYoymvIp2mQO7ML0HrCk3ITqRMoqNgzuKe/ejnyAWy+OdM5Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tn61qEyr;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0F0606A6B2
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0F0606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tn61qEyr
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c530a7692bcso437981066b.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 12:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711426; x=1798316226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g24WtGjrDwtAbT8uVgDBZBS1sLTLPgEDLY0Nz8GJPNg=;
        b=tn61qEyrtlCPJzKB6iSO8LmXQZHhTXn0PZCxv2oa/GvqD0cUHRSqKvQ1mjtXqADqV8
         OTtuNAuq8VqtAi1zLsBwkdQCiSqmHxJNem8ef11TBRLmvMO+c8gRIC/CkRTzNJ/dMDe+
         IReXBlrO6mnlVo4cxeVTwICnFa88aD3DoxQFiXDRtcHTyRjB7ZPfBJBog3IkoiN9POVE
         bVfp3OaNdkQU6+wzVRI/mT3ej2VTe0MKANFQlLDvnsBGTjaAcr3Q6xL8tDZv5hUgdQ1U
         012ivUj9KZcB7XkM8s8i56Ks4LBOKj2e8Qe4mnoACKLrZhRexCGkLxkOESjkgSwS/tTv
         p9dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711426; x=1798316226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g24WtGjrDwtAbT8uVgDBZBS1sLTLPgEDLY0Nz8GJPNg=;
        b=bpZZePOPy1F//eIKRSlATyPZgqKkMPFJN5qXIgVdcSFSab+LJZEfHqnkORIdSRdIwQ
         0LmfzU2HASoY/zZjBHd9ZisyUTAovPxCpCWFPDPn5WVruPbirn3QLSb4VWqNh0X3+F9P
         hvbPFRRZRrhI4LfUBEBHQou+9GPENy/Xc8hxbQHNQ+YJot5XuizAb2bMIqn0mt8g8cf3
         igmB/rmOz+XNEcDeFh46e3DzQDSAWhgxOqqtwlEk74n3GMx7N7i0mzLn4/B6hf15z/9S
         zYMzOumFSlXkiF/9P3HcEBj/KIBJuOoc3TMTjGJkrdbmFTTiSM/toUeDjSYm4oBEf9wa
         aB0w==
X-Gm-Message-State: AB4q+uFPl/8/MRX0oYfr+kD51wfp/uBeMOj7OIRmHLx6d+m4GoJ6UJKG
	tqJnJroma0WVPnXapjBWiIV/NE6FQW+1W9wsn0tZ16K45A7/z3uJ3Cg0gxFP62S65+ioqbVPVJb
	GuuNTLAez
X-Gm-Gg: AZFdTZcDSWPHMgP0WKdVAX6K50dT9KXSKbgYG+rXNG14ZS1F2rUJPILAsAuP4jK9/lW
	z7xH+BLquxsWSzmYAVUgBEl22cGkWtjmBeF0seWzUKWHJQsV6H7KvMHvdMxMSsjf4JWiYkhPA6J
	zeGCNJ2EPdPHcG9CJb1KXGOuS0e4n36NNibG0nSyVuwqTeuiI/5YIRGydGRiOzD/d6ks5jbX6fC
	OxXreLtd9xFcfkhZayH9YP3iebhO1jBIdAvnWQeh5bzclKrlRX3ZmXiedWu2DnzGZQ10bBt98g1
	PSs+tCpRuQ+fykuxMQMxE2Qa0pcQnOFyKIP+SrzSrL6oi+pZakivzS/xyYlgqEKue0URvjkw+l8
	NpIEBu0jCp3VmhJE5Zcl6BKoYKjsIkCVZ9JCGlLwqkq6NL0DYYPpAeYUHrhI1RJwPqfJu702Gs8
	XUDqRsNKlKEZBvpGJfK9wRSiCVrMRkLvDZU2muL4lw3EZcLIy02zPMlDS/WWUuzdCEugnd33nER
	teFbSo2BCN5vQc+JaCZtju+oKV644yRX7dfCJsfoxcGetAk4juOk94kxP/lfv+LCn9SQTZlKJyb
	dRwiyFPfYmFLMFBYg78CoCQe9lRNYyZzjbpD2cEf+YXFgme3fQIMMYgncSpqnkYBTj4qRw6tKHF
	FciAlfMGHXFqkR25MuGJMjWRIalVsj6c+j/SXwLV/jz8DwX8IEGGkpo60Aa3KIKPXEvmiaS5qa1
	a7M6wOgh9q1uiULNMO2vXyO1bvL2e1RshdrA2XVcNmACWp6SvHuQFbK86Oe8a5a99HwGMbmzkx5
	jQf/jsjCkONIy2NST5+mZ9LOBVnEw/EcW22nGUGf3CgaXuKVU2u5EF1LxVbcn4oITThIW6vA8tO
	Y95Obo3u/fo/3pIcoE18G6uHara/du2KRAQ=
X-Received: by 2002:a17:907:9688:b0:c40:5ee3:8698 with SMTP id a640c23a62f3a-c599c6df0damr125407766b.31.1797711425068;
        Sat, 19 Dec 2026 12:17:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm58060866b.54.2026.12.19.12.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:17:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	mhklinux@outlook.com,
	mikelley@microsoft.com,
	sashal@kernel.org,
	sashiko-reviews@lists.linux.dev,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 2/3] hv_netvsc: keep the RSS key across an attach with one channel
Date: Sat, 19 Dec 2026 21:17:00 +0100
Message-ID: <20261219201701.1672758-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219201701.1672758-1-julius@bairaktaris.de>
References: <20261219201701.1672758-1-julius@bairaktaris.de>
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

Since commit 17d912568984 ("hv_netvsc: Fix hash key value reset after
other ops"), netvsc_attach() programs the RSS key that
netvsc_devinfo_get() copied from the old rndis_device. Every attach
allocates a new rndis_device with a zeroed key, and the key is written
only when RSS is set up, which an attach with one channel never does.

So after "ethtool -L eth0 combined 1", "ethtool -L eth0 combined 4"
gives the host an all-zero Toeplitz key: every flow hashes to the same
value, and all receive traffic lands on one queue.

Start every rndis_device with the key of the device info it is created
from, and give the device info made at probe netvsc_hash_key.

Fixes: 17d912568984 ("hv_netvsc: Fix hash key value reset after other ops")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: new patch (Sashiko on v2 2/2)

 drivers/net/hyperv/hyperv_net.h   | 1 +
 drivers/net/hyperv/netvsc_drv.c   | 2 ++
 drivers/net/hyperv/rndis_filter.c | 4 +++-
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index c6033c4a8fb64..9edff5e054dbe 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -170,6 +170,7 @@ struct hv_netvsc_packet {
 };
 
 #define NETVSC_HASH_KEYLEN 40
+extern const u8 netvsc_hash_key[NETVSC_HASH_KEYLEN];
 
 struct netvsc_device_info {
 	unsigned char mac_adr[ETH_ALEN];
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index 2a218ef856710..ab9f13d7b6211 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -960,6 +960,8 @@ struct netvsc_device_info *netvsc_devinfo_get(struct netvsc_device *nvdev)
 		dev_info->send_section_size = NETVSC_SEND_SECTION_SIZE;
 		dev_info->recv_sections = NETVSC_DEFAULT_RX;
 		dev_info->recv_section_size = NETVSC_RECV_SECTION_SIZE;
+
+		memcpy(dev_info->rss_key, netvsc_hash_key, NETVSC_HASH_KEYLEN);
 	}
 
 	return dev_info;
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index dc0ec780b068c..bb0fde6487f85 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -52,7 +52,7 @@ struct rndis_request {
 	u8 request_ext[RNDIS_EXT_LEN];
 };
 
-static const u8 netvsc_hash_key[NETVSC_HASH_KEYLEN] = {
+const u8 netvsc_hash_key[NETVSC_HASH_KEYLEN] = {
 	0x6d, 0x5a, 0x56, 0xda, 0x25, 0x5b, 0x0e, 0xc2,
 	0x41, 0x67, 0x25, 0x3d, 0x43, 0xa3, 0x8f, 0xb0,
 	0xd0, 0xca, 0x2b, 0xcb, 0xae, 0x7b, 0x30, 0xb4,
@@ -1492,6 +1492,8 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 	if (!rndis_device)
 		return ERR_PTR(-ENODEV);
 
+	memcpy(rndis_device->rss_key, device_info->rss_key, NETVSC_HASH_KEYLEN);
+
 	/* Let the inner driver handle this first to create the netvsc channel
 	 * NOTE! Once the channel is created, we may get a receive callback
 	 * (RndisFilterOnReceive()) before this call is completed
-- 
2.53.0

