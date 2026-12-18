Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616805;
	b=z9iCqjZdXhjebPrw9aGJ2hSPq4vzMIhKZ2qsp9GXWUlICTezBof6b5FzafAMMnf20coH
	 juHU6obb35kwWpG9t/dc9xUekKUS/PYQVtDxAEgMP8SN/W0LgOWL37yfPyjpJOf9qXKSJ
	 0k5J1oIyp4U4fx2unl/hnbNy1gBNADMtG/JU4hotFKRWIo16aGSHyiM+oJeyqC4eNofqn
	 hWfQj1E6HIa3X+Vv2z4Qh5MNoV87JZu4gU8VJTmfWTyeeazS7cfM1M9tS/z+43Yxep+yP
	 rWwQ1XoER3B2fqX7ZsdlU3TotBgxut5yLfA7rpvAbKQPB+5nFg67RZCDbNORUVTrJWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fm300ry14CT9d7qQNT+UB49n64FaaSrX+r0t7x2kr5o=;
	b=zLhT32qdboY6Z8S9Kh5GmnJ0o0o+rWTTCkxCWxfDjsRcpQfxcOl42L9K8TbmHYuejW5a
	 mltmMAESeUYVDQNpOORXjUQqoDOAdK2HQv+0Gbwg5CiLkLpoQG+zQ8fTMfFb/dTtblZi0
	 rQcyfjb7C4/m7LaIQVC4TmJIwA5sgw1opt5zPhnpGxfBWhcm88LKFD+zMILXTXDsW+hJo
	 UZG4x9KzECwCL1t0eMi27h5zHgnIOFXGLbx0qZxIB8mWZg11/y3SNV17LqKH+l9QzDMSh
	 9B4rMdDkEaete/1MyTNewbwBPpNLnjZ42uJ/MIEX3bVlXs4FJHH/UJE3JntUhz2JLsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=CmdzR6T4;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF827606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF827606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=CmdzR6T4
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b413997581so1174186a91.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797616804; x=1798221604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fm300ry14CT9d7qQNT+UB49n64FaaSrX+r0t7x2kr5o=;
        b=CmdzR6T4v4zO67x916FqPwD3uINNKVuWsNawbBbPqFi4ouyQJ9tIjyWohatp0yE4vW
         CPeYpc+9h2wwg35pXkdqq3d1N/SI+VRFKMwU9UlYBB6xgJ4mCQicyjAbbEgKwctKrt9W
         Z621qIf+S7dRgZxduvj41m6955IBnZ1UsiggNhKHNa9zJhhMB6Qxhryu2/DJkJ9gZ/KF
         7tWeBG/jSgRs0EmdttYL/FI3j/8NK+f4L+IbAmqOZiTMt7Wpmymw17Ie+SjpOh393u6a
         R7feiH8ufXL3h7S7wPugbttoTg2TuHzjcnYwU2qqcELCDVb+T0CPfUU98YGQXiNzoEXH
         PE8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616804; x=1798221604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fm300ry14CT9d7qQNT+UB49n64FaaSrX+r0t7x2kr5o=;
        b=1sSSsrrVfphtoceAQbglIXXxUqfsrYQHwTN2RQXCTcpoPN2CtVETkUSUDc6c5KATdr
         Vjq6ewVa4txjb4TCMS6IGi1sJd+IPXwjDzUcrpErNUGY7cJ0Hu4A46pP/UfW3wImEwRb
         Lc6zK2mSpNmCAm26/XbrlWbaj/R8EveHPQExgvyuLu+frVTCrkN+PlSzWyqgXgTfDFb7
         HAIWxGfhCVDxTuSKB3DgQVX+PWmWyGS8etP3Oe70wH2TTKHTGCEXRfEJSIjpXxfRMob6
         U9zOx3kdFV3XX4ZlcT11W435WtGAdza6im21jcJ0xAawXZQ1cqRrCItP4TDTsjIvVBj3
         /kYQ==
X-Gm-Message-State: AB4q+uErVHw3vogAd6OV41GElgz4iYMoUClB2PSSeq70ylTxIbxGqMpq
	91+os01MsXeMUcqCTD/0waODc3Y51Mk0zEF7sQ+pnD5dnYMVdh8IVzMbkbJSeHGfvp9o17mTPuE
	P+/NtFp8rOkgGOEGRK7vYPnCIt7UcgS6Rrs14
X-Gm-Gg: AZFdTZcXYnnb0qfSqZy8MZVa1ZJ8sO4IvNYNF+aKRRMiKkSBtoVNZOyWSWHZgKzWyUV
	wMPFQaBaAtS/l8At6s/SQDU4iGa1VILblExz1tVguOIjgnqPWRxp9D/q2dFOReu73S0Wp0TleGg
	QcA7jeSXnU7EWVfuNgbBrTwC+WkKVLnfHlceqNh627r06TJmnDm9hCh7hzf+U7s9o5Ugg+8qmiP
	6XOvSeA4URQJw6W2U5Y3Qu6g0EniNsJph3W3OJMtR+RGpX4zpRdEtMEzj11rslqOfwsJnrMvcC3
	F47/rdVw/NfgD96gHb8ZoTmPj51IzqQ4BDOOfkw7yZn6AK/97+fPCbjhGmjDnGOYb3yuqnlFXXs
	n3Y7DVSl19/1rSVwgdC8IaBJphJwtYbuXcJZGUOXoY3JNNw==
X-Received: by 2002:a17:90b:180c:b0:3b9:6a50:d4c9 with SMTP id 98e67ed59e1d1-3b9702a216emr4477061a91.47.1797616803939;
        Fri, 18 Dec 2026 10:00:03 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a69fc47dsm191591a91.1.2026.12.18.10.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:00:03 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 4029440A11;
	Fri, 18 Dec 2026 11:00:03 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 38F53DCE155; Fri, 18 Dec 2026 11:00:03 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: kuba@kernel.org,
	sd@queasysnail.net,
	john.fastabend@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	tariqt@nvidia.com,
	Rishikesh Jethwani <rjethwani@purestorage.com>
Subject: [PATCH net v8 0/3] tls: fix device-down socket lifetime and offload state
Date: Fri, 18 Dec 2026 10:59:58 -0700
Message-ID: <20261218180001.50146-1-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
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

This series fixes a socket use-after-free and incorrect TX/RX driver-state
handling in tls_device_down().

Patch 1 sets sk_validate_xmit_skb while holding tls_device_lock, before
tls_device_queue_ctx_destruction() can drop the socket's context reference
and allow __sk_destruct() to free the socket.

Patch 2 installs tls_validate_xmit_skb_sw() only on hardware-TX sockets,
leaving RX-only and software-TX sockets unchanged. Setup publishes
tls_validate_xmit_skb() before releasing device_offload_lock, and
TLS_TX_DEV_DOWN records the replacement for the TX tls_dev_del() call
without relying on tx_conf.

Patch 3 extends the existing TLS_RX_DEV_CLOSED flag to include RX driver
state that was never installed. Setup and deletion update the flag under
device_offload_lock, allowing tls_device_down() to decide whether to call
the RX tls_dev_del() without reading rx_conf before setup publishes it.

Changes in v8:
- Rebased on net, no changes. v7 was archived without review.

Changes in v7:
- Split the device-down classification patch into separate TX
  (tls_validate_xmit_skb_sw() on RX-only sockets) and RX
  (TLS_RX_DEV_CLOSED extended to "never installed") fixes.
- Commit messages: name the functions involved instead of "the
  destructor", "the validator" and "the fallback".
- Drop the added comment in tls_device_down().
- Move the f08d8c1bb97c dependency into the Cc: stable line.

Changes in v6:
- Resolved the conflict with the recent fix.

Changes in v5:
- Reorder: the socket use-after-free fix is now patch 1.

v7: https://lore.kernel.org/netdev/20261126014327.1638133-1-rjethwani@purestorage.com/
v6: https://lore.kernel.org/netdev/20261123222947.1014041-1-rjethwani@purestorage.com/
v5: https://lore.kernel.org/netdev/20261116183519.3314837-1-rjethwani@purestorage.com/
v4: https://lore.kernel.org/netdev/20261111232930.2532497-1-rjethwani@purestorage.com/

Rishikesh Jethwani (3):
  tls: fix socket use-after-free during device-down
  tls: restrict device-down TX fallback to hardware TX sockets
  tls: use TLS_RX_DEV_CLOSED to skip RX tls_dev_del in device-down

 include/net/tls.h    | 10 ++++++----
 net/tls/tls_device.c | 28 +++++++++++++++++-----------
 net/tls/tls_main.c   |  1 +
 3 files changed, 24 insertions(+), 15 deletions(-)


base-commit: f35ff5412227ea4c0bd0a6f59a5d865ed55a4835
-- 
2.50.1

