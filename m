Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549189;
	b=Fkfb+X7ZmZkxsKpu4JujdaJRzTK240h9y9y3UB/0tqv0M60G3Ww+iqHx+Q/hR5z8HoSs
	 N6pF30Y1RnYl4JIeXc+kuZYbfdQ1VXgqOEJoReynHjNnYlVR4O8b7bTT5oBvHteelD4Zj
	 1oPbw/QJflNhUuoCMv0k5+ftVENNk/gJDtD3+SDdtBm6zUEaRNmSg/C/PcW0d+a28PhwR
	 NlsVvPFXxM+u0H0fuRa0LBmgDBWhOoEs2oJ6nBBvxJMUoqAxx5GyYfRw93b5EquXRFjRl
	 AsnGJ76TfvW+2G4R8YrGcpB+3ladRt4JF+wR2ujJzPfCk4rlnEu1vDRJH+JrK0cAV9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=stbf2hTl/X9GF+EXiLYwgr02S0s/TKCFHlb9hFwSWvU=;
	b=seG4/HU+q/p1BjrAuX5szhJGxIktlgryGdC+lZHIbftp9hzcJus7LqoQF3/Hi8HG/Vrg
	 Wc6XbZByMJsbSFUoJk+Fi+up7PQlLGN2XM+Pg4WrN5ZfXC2BVrfRWoQwkmFFJ7cdOuZEa
	 BqMzfet+SCpDRZ/gj/Nb3O1iw5aqf6DW8S70H4UwIHA1holDLV4KKpQv0aUmvQfU1e1ek
	 WSnaEhLZItv7sVVrPjZP7D9Slzxy8eZc0my11crGzvDzck7KPqC0kt26iwQP4Ee4VuNJO
	 FzST7RR7BTpFrXNw91YkSryjwRUfhxAxHSrNfi1pGqSrvm71ZIJKjAA7OwPC481u3tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="M/fgyGTs";
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF927606A322
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 09:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF927606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=M/fgyGTs
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so3303343a12.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 01:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796549187; x=1797153987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=stbf2hTl/X9GF+EXiLYwgr02S0s/TKCFHlb9hFwSWvU=;
        b=M/fgyGTsu8Jgs+f3M7eEdihCiOVAXU1OCfcedKghjz2U6fY2+pdcJhxEMxXfUzEVE/
         5zz5o1W7PF2LeQbM6slHseXOhi7INmvIVpezB/GHLpKYjmue6T+3jJTt2lAipX2ftRe2
         Kle6WDc6JzIVuca1v0n5z1QpI4r1KI8UcTOtPatilvZM4xm9yMEBzZpXzoRh2p5CS/H7
         dxZqcJiaJjd8o/tIsOt7lubZ+h9wdaUfTvBpyOgO/+G9IdKOhCOV4uL0skfbIdT8Cjjv
         g2MQd7ZalglPGikaNUbPRfaSHqEbKTNfVLJ1ybKfkl3/pTCKm2XU2sV/qxqq9QvTjjSb
         b9cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549187; x=1797153987;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=stbf2hTl/X9GF+EXiLYwgr02S0s/TKCFHlb9hFwSWvU=;
        b=Z4PtWunAyfJ3fz/Qnq3nMxxUI0nhrphs8yqbkncouJmivRR6zh7Yn8iihP6yK9k897
         UFtJrqqN4KCUbEmI06eRtfMu1okiT+hNNCx4/qyu8rdn5/Hk2u+u6N/f+eUTQSpvOGPS
         G2KzJ1h9JYGAzFGO45ujyT37NU7qP3Lszkf1iTFiA/U6l3EJRe6pJ+iy2GmUPzElBB8h
         DAV3HjkPjolvDZ+bQRfcawUBRYvxrMSAjmUYKvqHdg/EFpC8wH0SYWybhqrn9DyBzlGf
         1d+XkQgY3WFH56vgYnqQmkSqEBpbqmjb+yV+rvDqH40Y1jxo6hFOFuanKt9wqIf+xlk+
         tLAg==
X-Forwarded-Encrypted: i=1; AL+hErH1WgnHjbRFv3y4+FUXS5/MI1GkUFYEMeRM6+7jSXrEM2tZdGD4NHZ+izpD96qlaGkCu4il1cs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGABOPAe9UNmTp1BcJmSzpuCrtomVBl6YjFCzvtPY7k9qm53Wyd
	q4doGSnRnUbN27hg2vu2WdpL27MinncJNZkZdHacu4x/dGLBLuZV9g0Yq71lu7IEzw==
X-Gm-Gg: AZFdTZfqfonYRKx1dfX5wBDOJUaX3c7SYVZVpB6GJ+J9il5qnDvmsxbpa/x7dy1xPyv
	RZnsxFWQUZgWSSAQrbiEV3qu6wyFhxe6kkNsr8DWm5DhTnEDbnSpGiGpwxq0nFyYlfXdCF08CRg
	u6BpsEdmW664ZC9Noq9ZJN0dpSlPUEtOW/1SC2YfpTZiDcP8RWNi8AyDml4mkwxx/uEfAmDpHtN
	x+9zvvmtjW/xZh+4rSc49Aa6qN7BXMc9EH/XQ0Y1LZOENmMofDoSWe4q58jIfbvJfCRmHEhbrBc
	IQQsO7r5NKCvfGL1og4FSn6IJ8P4hdeOe2ytrOMzyBepC41yjWjzU3XxdEuMmwva4llzZKy/RkU
	8it4vP8lLEwMClvMuPMVnU3txxZD09c+JGGABVQh2Z2RDwb6p1zMF/iu5VTeLMXBdD8GUV3sr7D
	4hJlsbgQLW52rZmPs0O2EXumRu9JeX2Zs9qpn9pU0lwgj3aa9bULScEJSApnfm2DYzkDvP6gisK
	Y4nPX14vZi+utlR3ZRCHPw4ziAUmdhVDVbDFRpVj0kNWvLeybGSElxn2QW3F7Uf4xC8i97t4XtU
	DUEh3Jv9nCB2BxzXvvYsVNNN1W0bLk8/Z6EzumKnJOtKmKs1VmfpNDnC0q89+9kuE4ti0aX1cOe
	CsyJ49vj6LrdmrRQHITz+8tw4L+VrP5UVNlYo7WkKTOeWF5xAIR0AG0Fuu0/dxWayRV2zr2gBzQ
	rllk7cADQ7aBJWZ0nkboRBsu6lS6n2p3tcObpbecuBpKq4xmEbUA4MBilsTRkwzlC6vZlVrJB3B
	3jHuhldhcMAwFpCyMK2zdnoTom/HCvA1C+p+f4J7bBEXZBSe+KA/wIajb4W+eWecUIAqMBnzotk
	NKUBFV9W7JtOeYSfHsqNqv8d0fWCmImFx2HtoBXW+/A=
X-Received: by 2002:a05:6402:2b91:b0:6ba:eaf2:156b with SMTP id 4fb4d7f45d1cf-6bcc1f3d650mr4057795a12.38.1796549186772;
        Sun, 06 Dec 2026 01:26:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc01c4c0sm2245223a12.37.2026.12.06.01.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:26:25 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch,
	olteanv@gmail.com,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	razor@blackwall.org,
	idosch@nvidia.com,
	alvin.sipraga@analog.com,
	f.fainelli@gmail.com,
	tobias@waldekranz.com,
	linusw@kernel.org,
	paweldembicki@gmail.com
Subject: Re: [PATCH net v3 3/3] net: dsa: forward a marked frame only while its port is in a bridge
Date: Sun,  6 Dec 2026 10:26:23 +0100
Message-ID: <20261206092623.113031-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179651067106.3148.13104164913848720920@kernel.org>
References: <20261204222045.214014-4-julius@bairaktaris.de> <179651067106.3148.13104164913848720920@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Sat, 05 Dec 2026 22:44:31 +0000, netdev-bot+sashiko@kernel.org wrote:
> Does mv88e6xxx actually follow the rule in this comment: "The bridge marks
> a frame for TX forwarding offload only on a port whose bridge has a
> number"?

No. In the two trees you describe it grants TX forwarding offload for a
bridge with number 0, and the comment was wrong there.

> Would the bridge's other ports in the tree stop getting these floods
> altogether?

Yes. The bridge skips every other port with the tree's hwdom, and with
this patch its one marked copy leaves as FROM_CPU to the port it was
sent on. Before, it left as FORWARD for the last physical switch, which
was wrong as well.

> The commit message says such frames "now go to the one port the bridge
> chose", but it does not say that the other ports stop getting floods.

v4 says it in the message and in the comment of dsa_xmit_fwd_offload(),
which no longer claims the rule above.

> Could this be fixed in mv88e6xxx_port_bridge_join() instead?

That is where it belongs: grant TX forwarding offload and map the
virtual bridge only when bridge.num is set, so that the bridge sends one
unmarked copy per port. It is a driver change, not part of this series,
and I have no mv88e6xxx hardware to test it on.

v4: https://lore.kernel.org/all/20261206092438.95580-1-julius@bairaktaris.de/

pw-bot: cr

Julius
