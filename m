Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787462;
	b=Kv52E81NoSfdEBlqN/6lnqOeFiml+0YlPF4O+QP4FnFEru6hmWAgLpfilbykkdOWT+z3
	 MJhwFIhCinCtUM/F5yJyDG2S011YKAEfDpgF6s49+pjot0zcnfSGGPrEntwFn6whTtZkW
	 yeMP7145vGa9HitMPPTH1cMA+UozQla8XUYOiP84Z50j9AGtwdFy+CfqzpEJT5yg41DY+
	 9Mv8KKWWwXdttrAiDb6CKMzssQJzJZbNvU43c19im5TQrPH5044Ou9Ki+MvIE9OEWvNsX
	 cGv0IIZtWALxIQSn4tX1ekpFXB1lP3lgS8sxdHxr/cHjw69KeCRWnVyb17g8+Yr9Now==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yJdpPz8qc+fQivfmwCWuitDU0YAyAzDo+Nn6u2CnLOI=;
	b=EmP9QsWzO9wbPD6RtrSlA+/Yszzv6kzah7WrzBC7lymLL7hBCisikM9CldeteA5v/ITI
	 Z4G/GEpLy6FYkev/MNsaLMIRznLS5H8Vnx79h43thnaWe9NJW3RWzgXUcNWT3Vn/eX4G3
	 r57k2e8m/ntsgQzTwpxilvoGQB0U8ldukUFuC/F0V7RnP+p1Nz3VWYTZVoli7yVWCbtys
	 6mXKhlDdBjq9IO6RtYazDbUhdOkOzva0NXltopjzKrUKUmjUoeX7Ld96uDb41OLga0HTC
	 UW97ec5qKQ2JcVjcYIjuYW/Zi2u7h2gRw51ocvqMiRJg7DiOLZYQOdYda3a6Iv2909w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSPNdU+G;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42325606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42325606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSPNdU+G
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so771580eec.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796787461; x=1797392261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yJdpPz8qc+fQivfmwCWuitDU0YAyAzDo+Nn6u2CnLOI=;
        b=dSPNdU+GUIKPSAdHw0B865qigKNuJtLdkK5BNBXv1nzSfdCHXxG0dnUWfu7sjnyjYh
         0q8t5MuVOxtcHNL2Xbf884q5RiJhOWy0vaMnAUSrFK0UyXwmRnCigCiU4DEhsaYNALjw
         L0Qu7XVnKh688istVM6GUs2x9MFJW1hu7CV11495l1qgXMDraIT5/JvRVB0sfoPDYApn
         HXYxafbTFr6nGRUBE83cnXcEEc99VoslpP5RI6MoPRPZgWNv0uEj5OvAoSPSmRg5JeEe
         drEvFODMT0ZMng6aYggYcsd3BIDzja9EO/U7mA/b4/vHO9cJcMtWmUDebQI00ijGfLnD
         a1KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787461; x=1797392261;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yJdpPz8qc+fQivfmwCWuitDU0YAyAzDo+Nn6u2CnLOI=;
        b=lLcKU6x2fcgdvq7n17kxYtR1xm6HSO36zYYqFpfS7sCFqAqa1GnsJ64lTNgiG6Sn7B
         8ctKp3+HIMAAiaEESZltFUmEB4mDy8Xar4YwIrDLw5Vf9S38KQGHSAXLGDgOE0xm9VYr
         73tn1U0QFjl/gmiwElUclb8ZR1mxkE8H0sJcaSKF6EwNg50q9JKUDWDgX4D77XW45on0
         mNMifZzMl6K30MJHlf8BkR8dpVl98zLJQgFrnSzC0aISGI7vtl1IEcU8fi2DOLZBUP1Z
         4U2LtGUDwkP0Nk3WhwCq34qsTIG1sm4DjJ6urXBK0vwJ3JjHn33FcifhkKrOVGRBvqHO
         9ddg==
X-Gm-Message-State: AB4q+uHHoQvSRqmmYFBsxy38zzdiq2x3c06mnIGsfm50oxl0+AKJS0pk
	aJfztQxVE8eyisuBrZRY807NSZqdoa3xrRZuB+tw3dQtt93aSyxGjRYVjLmQgQ==
X-Gm-Gg: AZFdTZf+rInfWwThYYziegC4h177yJnpdWFKDG8TsbWdichLCOAhynfEUBY6kI879gD
	Cj7G03yAi8Fg+3BG+gc1o7Dfb89lxsNgR0E7oKy/kmFfP7HaYTl15JLWpgj5IM+WfZAmEdaYtBr
	5aoBgJTLWLIR0exirv7HiXO3M1//xL17WHwNN+R7matHXfAuomJlgA6Xmfqzq0MOE+Z4qHWNufg
	jEP34ShKGqfTjbXxgQO1V60g2aFV08mCFJUZsU1ocPpYFzyEsaUSGmQEqLM5XeHjhtz2i/1N3p7
	qxxSXdqk+megdvT41E8EmcnMNfqhe0Uyr53VOSNLK3q6koQ05ENaTA8XYl4DU7ikQ6x7mxydcvU
	vq1A0e/qWm/MEa3PoybX/FFYddTSjGBzCUE13D7jB3+3AeGDLhP0o5iYHTEwk9TAiV9s6Rc3ljU
	lhSdli0AWs+jNTAMTQfEGIj1DVtuKU7ZRRPovMS/TMrwazStpHhTlz8aUcqm24pjK8fgTu13kD2
	Q2p47BCXCVTZDX6eG+viBH7Oq+DV6m8jJqwJOA1sV6V0Fr4oyHn2BHuLSE+nseWqjY3nHNuUBrz
	RauESVuKEXDK2+vvWfrAoJCPkaANDIeP9oiFAUqMybK0ib0qWnIU4WHzdw3h+4rkTiqNoWb2F9Y
	wkqY91OeZt8SADfuVY9D6pFsp+LNV29CJ/WOAQG9nrtlveA==
X-Received: by 2002:a05:693c:87c1:10b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-389bc5925e2mr1396846eec.21.1796787461257;
        Tue, 08 Dec 2026 19:37:41 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2b5b:868d:da64:3608])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm2956930eec.13.2026.12.08.19.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:37:40 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>
Subject: [PATCH iproute2 0/3] ip xfrm: check reply lengths before reading past them
Date: Tue,  8 Dec 2026 19:37:36 -0800
Message-ID: <20261209033739.2472028-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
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

The xfrm printers trust lengths that live inside an attribute: a reply
that lies about one is read past, and for alg_key_len the key buffer is
alloca()'d before anything is checked, so a large value crashes ip. A
stock kernel sends lengths that match its payloads, so none of this
shows on a dump; all of it is reachable through `ip xfrm monitor file`,
which walks a file of netlink messages through the same printers.

Reproduced with crafted messages: an AEAD with alg_key_len 0x7ffffff8
crashes stock ip (SIGSEGV, ASan: stack-overflow), an AEAD or auth-trunc
with a short payload reads its key past the attribute (ASan:
stack-buffer-overflow), and the same for an ESN bitmap and a security
context. With the series, each prints (ERROR truncated) instead. The
other 30 crafted messages in the corpus print identically to stock.

Dave Seddon (3):
  ip xfrm: check the AEAD and auth-trunc payload before the key copy
  ip xfrm: bound the anti-replay ESN bitmap by the attribute's length
  ip xfrm: bound the security context by the attribute's length

 ip/ipxfrm.c | 59 ++++++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 52 insertions(+), 7 deletions(-)


base-commit: 06b62d179bbb5b62cba965dcda48a613dbc59416
-- 
2.56.0

