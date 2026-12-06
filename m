Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796563360;
	b=ZlD9SBbgoTrHtNoZIZmlUllPEaQChWsRzfoZRiDpo+E+46FlB8+Ia23IedJ+0gwwuTle
	 sgqpXrMAYdPAtU5yJbRf3ZxnfUgqVa5z441Sj5K0whNmkDvCizeyD5ZGxkoE2Z0IC6Lmr
	 wMtgzrdCBVq7erZZEdJpM2bRBT7KILn5RgK/gbk+/QpXAQIU+yONrwmExkKJJ7SXLowxX
	 dHqir5BO8npYUsZWlLjWjipC63WQJ/3VWRzo6J5zytnKhd47xXsA4gGpgZPb90/4FfBCN
	 vQZyBnJU03Ab2Rsez2F8GKuPBh3r9vL1yRseLkpD90aNkanTCQQ4G7C9+MMnAVs5yYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=QvVEMxhNQwWf/37NxQ5rKR2NjKSIVhhZHZp/Qpbh+58=;
	b=iBYwMi//uWBKDIXzP63LKVd7Fyoh8bvI7UpjfS/y97aDpzr6Sb2jSV1C8c8cs+wblEVl
	 40l9OBUMoPEOqL2pRoGGopF/u2hBFV3XztvCNezLdHP3v6eKmuA117W4zAgf2r2y7Y36f
	 3wVth5H8IpJqtLpCVryit06Y5JxryFLAPjsjWrlUYDRNrS3DMDQYCxtzmIIj9OozX5nNR
	 TmjxQL7eYnRpkw/OkkebbQ59lEeipyLoV7vJXgIFQ4f7D8KWcvOb6gHX5MhzLucEwB9PX
	 bxza4oiKEzFkx8N6WSQvBGma/kCvOIH4xW/7XpjUCjuwMTUP6GzG85THw5Nq13vQKEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJru8N+8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39920606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 13:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39920606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJru8N+8
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-99bf7b97f12so1691676241.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 05:22:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796563359; cv=none;
        d=google.com; s=arc-20260327;
        b=eK81sjbdzPQsHjE2YnMeLAI0bQwjrhDD9zoFCN0bEUrNrSshXPAFGljODpXMCxRsmf
         8ccZHFTfaLz29H6DaQvU7K61QXPn0hfKD3A7Vqx3VVmmAvpv46gFGWzDHeneq7scNOtB
         k7fbjpss/olkXCJl4FW72yVsnjffij2VQjuSGRgMA9eh1J3b2VIS52I2u6X0civAFF31
         RW4M2mTv/lep0RL+DM/NAx/Sw1dLntkkyQy0fpxuksHG4yB9YporiXeRaaTlsk/s3Fzs
         U6IPrkL4H8PLigChjr3/ehhaBjz/yft15kuBOZ7gngCxMVi9oL7eA9I2lj3DWl0MkO/K
         DUUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=QvVEMxhNQwWf/37NxQ5rKR2NjKSIVhhZHZp/Qpbh+58=;
        fh=GXhFizqFLNqOJrz0398vNjlQSKzivjRJK9WjQ1JJPC8=;
        b=QA2DfL9DCi2NyDQ8Mpy1fZbkWHvbsk20ryxCmYdURfGQ/hyVkcd/6Os+9PUzPEVYBQ
         yb39/LLJWp7ReHGGYPe/ZtQaCm0asJFigkfsQbEMGiVBdm93T+UMhIkOypm8P5sufYxc
         RTnfWkzDNS1ud/5feU9cx9iIb4seySlD+qTnM/nlJr3kSADDUVBjn6ZqfIosbNztF7F1
         gazwbWFkw5qLCHh46tmVEZH1mYrGY4PYzGmn87uih374ZC3zGDIrkjYXehIs7rKZ41+1
         AGZCntfsLwBn7NtxhuZknX8fp2UD1o1E+CgN8WNb9KMTNZcSYGy50U4T8eUjeXroL4vL
         ha7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563359; x=1797168159; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QvVEMxhNQwWf/37NxQ5rKR2NjKSIVhhZHZp/Qpbh+58=;
        b=sJru8N+8qoFVRXdJUmW0Z4NEH/Mofjhx2rgOvdPMZVaPHImQHPiJQhWL8aArAyDKYv
         ylvQ2hiBpHbbUNoHN3qB8ntNG2z+6ZQIb+xcn3b2T1DUqsKrcBdihv9Nn1m29IAn3E7P
         otqHq7sFRbw0EMswK5TeWR5rKKl1l8cKA30X+YtjQPbYV4G8rbV0KvFA+34Wpu+P9CNU
         Bbnyf1ny7jgPOZd7HNPq81bUXcwkVBefOC0lf8KgRCv76srdeGt3nrcF/eXbgXC44eYh
         esdmH9Oguhu78czCA/KC8zSnvDc/mzbQxHYFdI7URrUmehk5bpvxQXkKpEisOy5hw/i+
         TYLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563359; x=1797168159;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QvVEMxhNQwWf/37NxQ5rKR2NjKSIVhhZHZp/Qpbh+58=;
        b=k6D61Acjt5v+W00Ryo8xSphFb6VZz68IF6FZEucAUCWmAVE4+Q/kRjMJ7nXpmSnJGT
         0goZOawRGvWC8fhA/w1v6DmI+iTFwIQaHayzrNdbtGzAqHZi3mWiQlUn/qrDtmvdQMTf
         CZTmK/O7+0lZexTZb9PsVYkmRdAkxZSIiXsRlBjUBqdSqlIiBWAqIAUwsaITci4JRoEl
         ttXi/8GU5ng9owPHitZguRw9G3EpDmYCxFteUrpK2Ba+eWRPNJixswDBgNZvskWaKBzN
         /bIWVf1X2vrxo4ZuD4np5cGs2NnkaYMX2Na4kxKvWo2VnbkC2O5vj98dX0m801dYx0js
         ZWSw==
X-Gm-Message-State: AB4q+uGPoHjzAxz5Yk4bxjK9uXRtaGfAuy5rh/YyEl2n0cgyd3vJmWhL
	O5I40z0NloYVF788z0dMSIvfaWD25H9IiWlhywMgMsdigWn80SaWlBsl8B4BYg8s+0TPlOj0eti
	qsGKZIp9KNOm3/gTBGDLa3Rc19tlnIvGBLfwAAFo=
X-Gm-Gg: AZFdTZcg3aI5xQSUdLu0eznl2brrn4LriecNO98ew0vSkmWHquHB5bmKJSp5eeEVAwd
	S4Yb7z/eyb8UU52dcipKggOVtAz8pz6UaNsyHMg4iGZW/hQLCWuZ+/2kaIXlIIlOe0pCXk1MksD
	HEA+au1/imIKNBN35x4M8iFgFwaM4D4PgiWxvx98em/y26HuwCrgr6SWr5i5WiHwqeNRBuKN4ka
	ov7F0G7ltWH95iwYsXNoMd7y5NmCfBjwzLEApS+lOxXNlSpc/k1TqPezZcrhE7t6vWZmIhyML26
	86gpBbgYZqxs4b+nQFTqsFdGAwrnyMdpGthWmH5Iqwl2lWnroH4KGp67sX/boHz8YF8zYz5lKf1
	UrOwk75zPfPQXNLvqK84v22sGT4pQUMUtJ1f8bg==
X-Received: by 2002:a05:6102:1484:b0:7cb:bb7b:77e4 with SMTP id
 ada2fe7eead31-7daec72fd29mr4900835137.3.1796563359139; Sun, 06 Dec 2026
 05:22:39 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:22:38 -0800
From: Anggara Putra <anggaraputra87.ap@gmail.com>
In-Reply-To: <CALo22m1gHimbHb+-cf+C3ZfMszTssCNwAOfZpq-buE_w8tNeYw@mail.gmail.com>
References: <CALo22m1gHimbHb+-cf+C3ZfMszTssCNwAOfZpq-buE_w8tNeYw@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 05:22:38 -0800
X-Gm-Features: Aa3M54qxMP0kdjm6BbVD78Wh3ZDspFTbY_N78ultwkfYveBfAx0tBPzYdPgrfDI
Message-ID: <CALo22m2RcSLLg7iB6F_07SdgGZ10uuXSL_pGKs1crM3VMEW+MA@mail.gmail.com>
Subject: [PATCH net-next v2 RESEND] net: tcp: Mark TCP-AO key derivation
 labels as nonstrings
To: netdev@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The IPv4 and IPv6 TCP-AO key derivation inputs each contain the
six-byte RFC 5926 label. The protocol uses all six bytes and does
not include a terminating NUL.

The kernel build currently suppresses GCC's
-Wunterminated-string-initialization warning. Enabling it flags both
label initializers. Mark the fields as __nonstring to document their
fixed width and avoid those warnings when the check is enabled.
The existing inputs are correct and their bytes do not change.

OpenAI Codex assisted with the patch, commit message, and local tests
using the public KSPP compiler diagnostics.

Link: https://github.com/KSPP/linux/issues/382
Link: https://github.com/KSPP/linux/issues/383
Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
---
v2: Explain the opt-in warning and drop the Fixes tag.
    Shorten diff hunk headings to avoid line wrapping in transit.
Previous posting: https://patchwork.kernel.org/patch/15051434/

The IPv4 and IPv6 TCP-AO objects matched their pre-patch x86-64 builds
byte for byte. The connect, self-connect and key-management kselftests
passed for both address families in QEMU.

 net/ipv4/tcp_ao.c | 2 +-
 net/ipv6/tcp_ao.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_ao.c b/net/ipv4/tcp_ao.c
index 857b868..ecf397f 100644
--- a/net/ipv4/tcp_ao.c
+++ b/net/ipv4/tcp_ao.c
@@ -445,7 +445,7 @@ tcp_v4_ao_calc_key
 	/* See RFC5926 3.1.1 */
 	struct kdf_input_block {
 		u8                      counter;
-		u8                      label[6];
+		u8			label[6] __nonstring;
 		struct tcp4_ao_context	ctx;
 		__be16                  outlen;
 	} __packed input = {
diff --git a/net/ipv6/tcp_ao.c b/net/ipv6/tcp_ao.c
index 01a8472..e448ea3 100644
--- a/net/ipv6/tcp_ao.c
+++ b/net/ipv6/tcp_ao.c
@@ -20,7 +20,7 @@ tcp_v6_ao_calc_key
 {
 	struct kdf_input_block {
 		u8			counter;
-		u8			label[6];
+		u8			label[6] __nonstring;
 		struct tcp6_ao_context	ctx;
 		__be16			outlen;
 	} __packed input = {

base-commit: c1165beb053a652299b1503b2dd7674ced0b1596
