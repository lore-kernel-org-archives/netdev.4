Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818088;
	b=L9DuRSrxIJ1ATqYpHnxOj0TD5zV7OwkxZBYqIFQWuaX1cwy1yPXNZa98KV/WjWMVhrH9
	 jayXGysEwAw/8wQfObsEUa4N4rHKOL67h0QcZ/SRLQMgwxoC2u5ASWe0bgn61O4jnqx6a
	 Vwt+t1bXs9oOYx89rVI27NLgwrjuN6oscZRVwbOjZadyKwSd0KnivPIBa3LkjV+m0VaiY
	 S7snMhVIMZUJj+/MYgt13/8PYQbjCbjTkd889IdMfV8b45GZtmTVFS7wqaKMPG8KLw64k
	 fXKXkTB6lFcON5EZCODPI+rxh37eoueLNrtFiN/BMjIlbaen+r+6/8348vQR/JHTdtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SDJUpE5VBJdpx26bfK9ad0ChUSVcME6omHWC89KnDsI=;
	b=fu3zVlQvqia03lXX7yUPmm6lgMVpKjU89hKjtgpbpH4ySXXTT/3i0B7aU/MklWCE6Ho6
	 nhFfp9+EaBJGC1Vrku8c541pWlcle3PTrAYozXK7EWS8tzY6hBoy2y+uewvFyA9uehut/
	 1d/CMF//UzqPTHIJJ5Bp2/DtzEdguowHwDs1Xr+3VEH9Xo32KmcgSONKrttuPOto2f9bB
	 TW+L5VReOqTJIB7oPMH7O9Ijvo7gNIcxzk1KfuInq5kp66ts1kqpRWPbl2thEuMo5K43a
	 j9m5wvXp7etLzfpFjuMfBIhrHQ4IzkPzXcfJLSRd79F7kq/bu9dARDhnq451oOTUZvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJIQHCjO;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E18C606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 15:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E18C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJIQHCjO
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so63311855e9.2
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 07:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798818087; x=1799422887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SDJUpE5VBJdpx26bfK9ad0ChUSVcME6omHWC89KnDsI=;
        b=HJIQHCjODXM8WneWGRCjpOUwptSEqW/FPYdrjwJNNecnDJFZBPiFehOI7eesJlDiO6
         jaxmax2U6VKHgqtwiqkuihoTgVe8WoJ1X07ykZSKLcf+Qzu+ES5UWV7qRc6iWcwWUQbO
         7spT5G1Rbd3chb6gEFOmnvmH9+rFXGO6IuDvV7JcUSBpyzEc03U+NEsKcIb6EAbuXyoN
         CNjVJ0frzmaAUogxC5wqoLGUyYjjIrK/Sy7ve7MXzqho3KbTG0+eEre38XP2Rv+FBI55
         Lyn1adHDpw25LxSUx3i6lQuyhVJ/dZS7dWfInckDDpqrSo5MH1maD2jrSa+nFr6SLWZr
         UemA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798818087; x=1799422887;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDJUpE5VBJdpx26bfK9ad0ChUSVcME6omHWC89KnDsI=;
        b=2JquGCuoykUyA+Rrilu6Z/W1uuKUgfJUQ6GrDHlaQh2QK/C0UFjeVn872QKMdg0ZRK
         a3Z4ZARdFeZIDWNtEspNpQCrmeVgXLWib/9tYWGrWFwt9A1ZQJIaqUvG/bbKEoTSiAqI
         Toh9q7J5kPC43SvXPVa2Iq7BVcCE8IiructFRFIs1K0obWb8nHfPJhLhc/WCs/kM6ymA
         +xiIrI3aU2570zFQX+b5RkY5xm4bqZaMK+Q22z5MWj563NYV1/slx9byoiUuSEnkVcjP
         rnO6FJS1vuALRXXrAtnZbQRUGJz7tNR4goZHNv6bLHgNWFM51w308gIpCxhxnwsZoYuo
         yTJA==
X-Forwarded-Encrypted: i=1; AL+hErFePSGxJHuCHmrQKNXl9QwanKJqejRM2v05jhMfz7I4RkVarD1wrwiDHRzKb22nF53TOKQxW1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uF05u7bsTq2X9Wx3ZJk+/z0UH36dd4Kr03pjRxZTeJD37LsNgBf
	LHV/HqlFnEmzNNa0O1+RtgDEoUKVv6X9AN7mKnrDg8OIV/EaS8daP1VP
X-Gm-Gg: AZFdTZdxpbeiSa1QpyBKsdwftd/1qoX0rQFj++mCY8esK2dADilO9sdcnxkQyuZupYr
	aaXD+vveir45UkaWVeCm04k91SO7B4efynPPpslOHDzQyHnw4d4FLHXGdj3F324SB6SkPNGBlr7
	VETtFYVRJRghcJzKPWCLLK+bED++PMlauTGWd26IVWM5yRkJ8cdcbARzn694wXSgVpl8hxkDKy0
	fNIMeg/4Ks67DywWlD2U5tKu5W7y8CvUbLGfrlNorstqI7jn9zm3FyxfWSzu7LHyauKeLHBLrrC
	GcOwiaH3BvjpXsma6zXPZPKZ5vrz/yP0gJk4f7KQkxJktxnWaTVCQZCAKFf1Hed0AewBg+jV8ct
	7/KZ/1lz4cZroO4ZMD1TqXH92p8TtWvbnAMfDG9mpLa57aurxLhUG0in9XDXE04q9vbjWQ9vqod
	2mnNQwv4UN/VJyJJwVjalpcKqC8uGzdMNAkG/nuaQRBQgdNNUdb4Pu+Kyd4wFyIIntYdRx3jxhh
	aPY+8GB9XjBOkPCoONxyIjXcianWb8CQhdVZsSFlZjxbIcNXwkIKny9tLLr2QZl6N4LNHlTRWkB
	QCYKBjtepNWOrVK5OA7pZboPJuGugv/Oolq+6Y83JRGNbz9A
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr457853995e9.3.1798818086790;
        Fri, 01 Jan 2027 07:41:26 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm836835535e9.1.2027.01.01.07.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:41:26 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Shannon Nelson <sln@onemain.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Raed Salem <raeds@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH iwl-net v2 1/2] ixgbe: do not handle VF IPsec requests without IPsec support
Date: Fri,  1 Jan 2027 18:28:28 +0300
Message-ID: <20270101154101.574462-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101154101.574462-1-omermetekaya0@gmail.com>
References: <20270101154101.574462-1-omermetekaya0@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adapter->ipsec is NULL if the security engine is disabled in the device
or if its tables could not be allocated. The VF SA requests do not check
that, so a trusted VF can crash the PF by sending IXGBE_VF_IPSEC_DEL.

IXGBE_VF_IPSEC_ADD has the same problem, because the vf-ipsec private flag
can be set without IPsec support. It currently fails before it gets there,
which the next patch fixes.

Return early in both functions, like ixgbe_ipsec_vf_clear() does. The other
users of adapter->ipsec are only reached after an SA was added or with the
engine running.

Found by Sashiko. Tested in QEMU by calling the
driver functions with adapter->ipsec == NULL: the delete request causes a
NULL pointer dereference without this patch and returns an error with it.

Fixes: eda0333ac293 ("ixgbe: add VF IPsec management")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v2:
- Check at the top of the functions, like ixgbe_ipsec_vf_clear()
- Describe the other users of adapter->ipsec

 drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
index bd397b3d7d..138d35bd1a 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
@@ -882,6 +882,11 @@ int ixgbe_ipsec_vf_add_sa(struct ixgbe_adapter *adapter, u32 *msgbuf, u32 vf)
 	u32 pfsa;
 	int err;
 
+	if (!ipsec) {
+		err = -EOPNOTSUPP;
+		goto err_out;
+	}
+
 	sam = (struct sa_mbx_msg *)(&msgbuf[1]);
 	if (!adapter->vfinfo[vf].trusted ||
 	    !(adapter->flags2 & IXGBE_FLAG2_VF_IPSEC_ENABLED)) {
@@ -988,6 +993,9 @@ int ixgbe_ipsec_vf_del_sa(struct ixgbe_adapter *adapter, u32 *msgbuf, u32 vf)
 	u32 pfsa = msgbuf[1];
 	u16 sa_idx;
 
+	if (!ipsec)
+		return -EOPNOTSUPP;
+
 	if (!adapter->vfinfo[vf].trusted) {
 		e_err(drv, "vf %d attempted to delete an SA\n", vf);
 		return -EPERM;
-- 
2.43.0

