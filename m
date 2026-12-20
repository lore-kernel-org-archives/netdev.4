Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797737711;
	b=t+mxsvGIYvhaBE8hsCnbdnQewG/b4Z4sZMKZC61x6ZJ5mHIH2FUEZ+0jrzjKS1hr3CV9
	 G3fbICxUVtDpKUCZGs+QFV+p3r4jlIYTfewk2tmEhrOgIVrd34vY3HDBUkoV+uEKmIH7T
	 1YgiakunHRNBDD1VxwsTkistA70Q1INS7QUfnPQd9oqmKrFrSOByIvPKlh/r/UpqA6Ry9
	 W7R7dlEm1ctWakUnvHXG21Rv7hkMw80or0uei+wI6jMTHYXnLhK51TKOZMUMOi5fHR14m
	 fs8rbdEQ86Xt5vQEWSE5DqRLCodr7gW9Ny4BI9SCU9SVIZ9sPwYQJvXwv4YVkUtxTuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797737711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5+6wLoEqX4/PPn5yDsjwOYQpdENNzhGstsdEBzMJS0U=;
	b=x0Y9jhT7yaVG8Xyo4NYOiSUAlDi28b1jwQdqrzWT0tWWoKONSId8UmCKde8aSGXsDJaT
	 1otUyTNq83U6MSwguKRdEyLn+OURH4Ri4vLCwDOl6EHoiZ2IkgFW77krlYqtuQbqR1xaO
	 V52WAw0zFHMfSD9c21cbWO0b/wNLkg+p1Cb2caC56LDhmFJqJMcbu9w+ZHsyd16cJDSq2
	 H36Bzdtggcfcj9kdKC1G4tXiNQ/9QRg+JoPO8UfaWfBAEHpq5UwWCvjhT03XaNo97O7gW
	 +DPLTfSGJUnezBCztAy4dOM4WeR0/iE9hzx+y7/4hrVP4eDxyLjUzJX5NKgNC4DHTrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p5/SEeZX";
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CA2606A325
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 03:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4CA2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p5/SEeZX
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b7f44f6e3aso18061117b3.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 19:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797737710; x=1798342510; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+6wLoEqX4/PPn5yDsjwOYQpdENNzhGstsdEBzMJS0U=;
        b=p5/SEeZXlO6vB8tnJ5n1PW4pKosEXOmBCdRJe1vwBatdOyfoH2tMFnbQ0kfbOugJyB
         lL0/aI3XFPMeLQ7q9z0z69q1kiiTalv6ZGlKxg1cEUQ3zgpDhWf8ArPt9vGoU/cx9rlN
         4WyDVaygPJgStJ9EQAynKEBhy0250Pc/Co61l2SqON/w6W2k3IxshapZgLlCFWCqbE/s
         d7y1GSshiu87I0bKYDfZiYXgnysvOuWS+rk4GIg1qAg57o1JrLBoI2CtXhQI52ETWAq0
         SgMnFqiiixXvPsnf+6rYXJJiuZZlOCl79OZM/xaHWIEybiAjIB2c0SuNqr1Z/aarOzPT
         fNzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797737710; x=1798342510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5+6wLoEqX4/PPn5yDsjwOYQpdENNzhGstsdEBzMJS0U=;
        b=fs5/+HL+ML9tNyTBuzGTPp6qATBKfluR4bUqqzXxl5ZCrthcsQX8hT8RgU7nnOV3Ld
         LV48HHKCVvBd/ZaF0gAV6ZxBVAuV/iQi3nMuHATZWdw4tNmm+vVLs+WbHmWMn8N0Z6rb
         QVwK9vFQ0w8TXUtPDBc7FKaQwEsmtgcSEYlccU1jXlISfGn7A2qdoxXa/Lk5uxo2e0Z6
         xmZra8fk/t88tfvw8J3y5CASxdCuf0fQUpx7/wLTE6VjPqPRSaMjaL2B3nE/UKHitlvy
         rydswFz5Q87R1E42hdapllH8/DKOMjWsReo60DrHVswAjO50zheGmXRJXdbbhHs1cz/E
         eCeA==
X-Forwarded-Encrypted: i=1; AL+hErF0nK6fLs02Ql1PK91L9JoHUxq9hPt+YX+L0wgYrK6N4ius128KcFh68uHnK/Dy3631hDejkYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpEmfMdO5rHIcmoPDRc+Ts5DCMRM5Ep7c7bW1pJn5KjQ1pPAMu
	Zt6UtXqY2u87AXBN+5j/TIB3ApFoMkpm9S62Zqw5lNp3Gd1UO14JMg7s
X-Gm-Gg: AZFdTZewW8x3Yg7Epwbyn2pqMfbbTdBzF63pCU/BBTFSyvxs6ux9ylVyIwr5R+jPtFR
	ChhVWsEHWIKkh2XOwXgsJv4GYw/BS16BYI8Y9ss/koUpn/ZxK7Jy5wCL9kTlpv2leiJJk0BgsMy
	2HM2Z5PnucB45tXNW9A0nuBOR8TAcGxt+wSvMGyn920OdNJ16UFx1fSZKdjnijTWGDB6JlaIBOB
	zas/vbpdxc4Sk+Xg4RI/v4fyOQh36HdweAzT92tRWIRAUuzJTYrovUc6b1lFkWZG+PmgevS5kbz
	7ARj1WBRLKBePrCrXYuiHdawNPXv8vGzSdlSHYZ8AzLdCoh2x9HggeFjMt5AzhwIOfXTRTXjPRT
	o0MDFO4y3e2jke658TONi0taHwSyS1DyWPNitI+v8SvS1eio614s3+3skyGN1TibK10CcYg3oJ8
	/NrMN7UYQVajfhBojrR5EW7uzwTcu4T6ZxaQbziWE6SEmPkszzRxw0nd9OKIq4CbEXjqsPAl02q
	6lz57WIn3J55+2jw9z9f+sMAV3lsIH+kiWSmkP2CafClXJeVQhpYjAhqmCeh3RxEeOaJ59L3O0B
	vYaKG+EbLGpQHSFcFhGDsHBrXRYr0k666pMTv+M7E9hF2/WLEVQeShJvbqMdEYo/LX9YUkI7cbs
	=
X-Received: by 2002:a05:690c:693:b0:8b4:ed65:1f43 with SMTP id 00721157ae682-8b8e4e94b91mr11488127b3.66.1797737709819;
        Sat, 19 Dec 2026 19:35:09 -0800 (PST)
Received: from VPN-158-226.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm15822077b3.2.2026.12.19.19.35.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 19:35:09 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	Antony Antony <antony.antony@secunet.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Shaomin Chen <eeesssooo020@gmail.com>,
	Roshan Kumar <roshaen09@gmail.com>
Subject: Re: [PATCH ipsec 1/4] xfrm: iptfs: free held packets on SA delete to fix a netns UAF
Date: Sat, 19 Dec 2026 22:35:01 -0500
Message-ID: <20261220033501.66140-1-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axkwEUulzQSXwg94@gauss4>
References: <20261201032200.37030-1-juanagusnicco@gmail.com> <20261201032200.37030-2-juanagusnicco@gmail.com> <axkwEUulzQSXwg94@gauss4>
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

Hi Steffen, sorry for the delay. Here is my LLM review of your
LLM review:

On Wed, Dec 09, 2026 at 11:40:17AM +0100, Steffen Klassert wrote:
> Can checking xtfs->dead after __input_process_payload() leave
> xtfs->drop_timer armed or leak an overwritten xtfs->ra_newskb?

The timer can stay armed, but it has nothing to do when it fires.

Both stores to ra_newskb, in iptfs_reassem_cont() and at "Start
reassembly", are made under drop_lock, and each is followed in the
same iptfs_input_ordered() call by the dead check under the same lock.
So once the SA is deleted, either iptfs_delete_state() or that check
frees the packet. When the re-armed timer fires, ra_newskb is NULL and
w_savedlen is 0, and iptfs_drop_timer() touches only xtfs. xtfs stays
until iptfs_destroy_state(), which calls hrtimer_cancel().

> In addition, because iptfs_input_ordered() runs without xtfs->drop_lock
> (and iptfs_input() bypasses the xtfs->dead check when reorder_win_size is
> 0), two CPUs executing __input_process_payload() concurrently on partial
> inner packets can both assign xtfs->ra_newskb = skb before reaching the
> xtfs->dead check.  The second store overwrites the first skb pointer, so
> iptfs_reassem_abort() only frees the last skb and leaks the overwritten
> skb along with its secpath reference to the SA.

This leak is pre-existing, and this patch does not make it worse.

The store at "Start reassembly" comes from 075694765446 and replaces
ra_newskb without looking at it, so the same leak happens on a live SA
whenever two CPUs run iptfs_input_ordered() for it: the drop timer
releasing saved packets while a new packet is processed, or two
receiving CPUs with no reorder window. Both stores can come before the
SA is deleted, so a dead check before the store would not catch it.

This patch does not touch that store. The new dead check frees
ra_newskb under drop_lock, after the CPU that stored it has finished
with it, just as iptfs_drop_timer() already does. The leaked skb is
never processed, so it leaks memory and pins the SA, but it is not a
use-after-free.

I can send a separate patch for it.

> Checking xtfs->dead under xtfs->drop_lock before assigning xtfs->ra_newskb
> or arming xtfs->drop_timer in __input_process_payload() and
> iptfs_reassem_cont() (and before re-arming xtfs->drop_timer in
> __reorder_drop()) would avoid both issues.

If you prefer the dead check at those places, I can do that in a v2.
