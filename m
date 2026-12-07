Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796685038;
	b=3lpsRk5mgO0IXTAagHPtP1v5ZF/7TJNLiwSt7FQyD1ga4G1HuevMVCcbttdWJjOdNxUs
	 iEgJYsaHj+H5Z6V0ig4uk/z/9CkRtzxQJk5TfOeNpwgVDMXb46ky+24WfxefQ3yRN2nWs
	 rmKxTUEc0BYMOR33ERyNAOO0jK/gsk2UZMvTYFgulDJqNYl+011SuOUPljIc6PnuRo8vf
	 wcj+7m8+HUNf/P2gXg8gg/2EfMFyi9r8/B7SEVu5y1c8IodS4Cvudmn/zmQWcSYsXS9cC
	 pPGxBfawAuVHGJ+IPaDY8JnI72UQYoLrwteKIZK86r1wfxhsAzjZyjwq9kv9Gn9P+lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=xhy9yxMRDWHb8bObzt4hzp6XPYSzn7VbPT2f0Ds1/7U=;
	b=h6IDHCpA2nUqK8on5y5wvIUV9a5TZEk6OcacSaY/IuKOv5YjAEbRcG9j6t2xeXFGYfnt
	 PTsIX/vkm3H4fBSXWYPQdYZLMZLVMz56+eA8toigYBdfv2v8cUApfgG/cjSNIWhhi8Vhn
	 hCiTMOqd9HQ7IBH54sueGNZ/SUUoft8BS3jxyv4xetY5E77FsJ7DwqcRAq1G5KG4HnisF
	 z1Mru1MY02Cx6BksTgzG2siiB/Gbkac9sD4crvgvGG/JupMhCvoqcWWaP6SSIiSEfjJUy
	 9BvWQ0ohXKaxsoBmJFHZBEp057V5WdImZDB/UvPRTz7Tm/59zflm73hHNt3hRl4XxWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVEz3WZE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF22606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 23:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF22606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVEz3WZE
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so5540395a12.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 15:10:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796685036; cv=none;
        d=google.com; s=arc-20260327;
        b=Pw8Tvd3f+D1UTK9gyMJpTrUBPp2tAIu9YfF8QnXwWIAsc9mubc1jhGPXYhCDYOJ267
         Hyj5jEpsyQsUzAS5EuLf2AwmN8IuzZsY2Feujl0UhbD1nABWxWtFZ/MfFDZTCsQY78n2
         1+oNmGL9iSzmYROfpVxNiHko7DkSzVuzcGuP160ooDDutcf/B02TIzYJpvuFEsXkIi+I
         yOaxU4/6YUEA05+ekAExD7zgFxi5XrformAjYcjQKQy9Olwo2MylK+bV9gQIuFrwpxwM
         xfceQiuaUWZ4uttxZ3D6rHWSOdfchBdSDt+aCfobkKhsSjhEjP+KWarOWrGf1xl8ecyo
         Nufg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=xhy9yxMRDWHb8bObzt4hzp6XPYSzn7VbPT2f0Ds1/7U=;
        fh=yOdh6q0szzb2c5Y8oJ7MC08Ju7UtvSCKeK/fbkQIY0I=;
        b=XfXT8Vq/J1iydMieUdem6nwvWEq/D8f7KIq3pEjAHvCVikJPVJKzsnInXPB+2JbV3i
         uYY+oaSXOGe1lqLgYyJt9vLNCDdCWLcEeA9Tf4p5kVOzUyYKlLM7bgGW5U96Pwru8tnv
         3cgUdFYmU9anmSZrSa40//BZm+QMvLuPUAtRIUH5hloACY57EANbVtBv+fw05HSW2SV5
         Ap+U0zLHM9FC1YRiV59TcEvRWpC9JzVp5LkyumbJJ+/hdTp8bKx0jVYX0ZjzapSThezA
         s07yecH392IYOLXzorGdwOZpGqoDRRAD33Ka9q4zYsW7zU0Zq1Rmxq9HWSoVSZNNPTr9
         1sxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685036; x=1797289836; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xhy9yxMRDWHb8bObzt4hzp6XPYSzn7VbPT2f0Ds1/7U=;
        b=nVEz3WZE+Fg4hMo1ac0b5tsbbpvE825c4xIZ5Hev/TPpmZh8vkLnlsLeu/dG2O6Yle
         woCjKUqpPun7oIHn6sZhpEJ1u+s4j5uemi9mMIXU1PM/InA/AkYorF2eq26QcuW0oDtt
         XewXKvD1syMvYJxRSiVVKcXVB8WZVT+G/edOTiMA1B1Cd2ZBIGZDgsfsqQCYxZHEC36E
         3POuBXs85xEEQmFgra4p/2srv+Nuh7IX/QTKBAlKZN7YL9XH6rLNijaS/77WHZ5RZ5UY
         wHD485BludFh4s+u9uZDjINH2bRUYu7qXv13ocFuSKWIJgwU5FUWRfvaeZv05uhUz1dB
         /GdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685036; x=1797289836;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhy9yxMRDWHb8bObzt4hzp6XPYSzn7VbPT2f0Ds1/7U=;
        b=fgp3gpA/niiXNHpm7skXZ04C7UmjNlGuzQLdq1sdlk42TrOpqJx7QXN/WQjTJqBFVw
         JGiAX0A4SAq6k0NpPv3fuXA+b3RLYa/GysJh2mOtGRFrhKd+RYu7UsjGnllXjeKbLJTX
         WotiiYZlQbEEMt0hAmNR7qdbEQYNWuZIxa6xb5zycgqtLU9bPWeT2C84nghlvgnaDLW5
         xlFz7T/2zPLDC3D2LwWxVF8J/8gAbGQ2dvVwUu055/lyy06PQwksfBy52VpO+jNCSt6h
         1Rokmhc9A6gjkuXpn0nRF+uWe6sJ6s+py8wbdGXwragUAtdG8OaWk8R2ISV7Q5iKTVr6
         m7wA==
X-Forwarded-Encrypted: i=1; AL+hErGKzf++VFjo6sR+1/haS0a4urBW/TOFWlkOhV+HF10WKFQUHaUsXKtf9vWVE0cZF73ZJUNFUdk=@vger.kernel.org
X-Gm-Message-State: AB4q+uECK+wPg/9mZ7VFUywDpiD34b8v1ayR00UDZ2dC3X3264DBE3vd
	clIefWzSwFC5x/Axr+uQjUSIjHa7H/gd3gMYf1Cqb9xWi5GjRPWMeoRx5sKTihvLFvnoOBlldvO
	rD1KROcsgrB0GFjNodOTVLqNEYvB6Fws=
X-Gm-Gg: AZFdTZfTEpFDj+k8D5bi1sCHk5dlJT9Rd0ZNq34CDm5N6s+aWV4+jeCU9PLDQb1NIIY
	U+a9gL0R5iwtvvKJIKtEgb/D1gCW38DbaiBcuTq8G6gj+J+LFHFHB3tk4ONC010TO+a+7eGLCru
	F7GCp3+6yx/NH0IlCce9eZbZ2LCT8tMW+hjs8dL1Herf8sy6lSkW+qoRk4TzHHIEFyrfu42j91x
	l3ntJx/HgSl6S6ftdZFkuLQwm0D5E7C7UF4ftqXMgkq52W4NaIYGIDZYxM84Dcg/zsBTtbdYdp4
	B/TU/RD1muMm6froFyY3Te5iqtZk8QV8kgD/j5lJfrojAXtAf/Zho1KXhoKBi4cjHIm2IRtNm3P
	2rGDQrgrWwD846yU8d0OQsVOihRz6n7o0iG+7JQYLPOl7gUgm4XcIYKDPlIshhIckHPZbSHJwUM
	mPDS+IsxYqn+hYjBgaODjSGbdkNvdsb6KDASV2+C4d52CC2rOp
X-Received: by 2002:a05:6402:5410:b0:6bc:a8dc:54d9 with SMTP id
 4fb4d7f45d1cf-6bcc192c276mr6726863a12.22.1796685035890; Mon, 07 Dec 2026
 15:10:35 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Tue, 8 Dec 2026 02:10:59 +0300
X-Gm-Features: Aa3M54r9z3myaLTCKs-boRzyl-rJrZVeD6QHQ5CWpgR1hNMkCWSrzuyqnrkhtJQ
Message-ID: <CAMnMt5Zj5JFp9vw=1iWAGpa9K_jX2g9JqGPqC6GRftOKkTDeJA@mail.gmail.com>
Subject: [PATCH v2 4/6] netxen_nic: separate TX and RX stats onto distinct
 cache lines
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From c0914785a404a28e8bbb61426b46504f5d8f71c6 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Mon, 7 Dec 2026 17:20:34 +0300
Subject: [PATCH v2 4/6] netxen_nic: separate TX and RX stats onto distinct
 cache lines

Group TX counters together and place RX counters on a separate cache
line using ____cacheline_aligned in struct netxen_adapter_stats to
avoid false sharing between ndo_start_xmit() and NAPI polling.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/net/ethernet/qlogic/netxen/netxen_nic.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
index a8100bf19108..839c2ce1eab9 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
@@ -593,13 +593,14 @@ struct netxen_hardware_context {
 struct netxen_adapter_stats {
  u64  xmitcalled;
  u64  xmitfinished;
- u64  rxdropped;
  u64  txdropped;
+ u64  txbytes;
+ /* RX counters are written from NAPI, TX counters from ndo_start_xmit. */
+ u64  rxdropped ____cacheline_aligned;
  u64  csummed;
  u64  rx_pkts;
  u64  lro_pkts;
  u64  rxbytes;
- u64  txbytes;
 };

 /*
-- 
2.55.0
