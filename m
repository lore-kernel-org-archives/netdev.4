Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046387;
	b=ufgspaes6/KGcWTv5XdCdedwx1FBpiDKl8HhI9LzUH3Ym5A539cfQaf8jCZ6Lr4rUkab
	 UVO2wddVlDQ+DSK1sBcnpXHFSvHvORT6xFtpXIfm8TV6LhMuptAG5f+i8YV+BO0dAPxCQ
	 JJjwDnXG1FB7+Y6ft/VU1P2OiBAKSFv7W8a6NlFP5gmlZo9ZOVUqsvz5GBOkM4iOISBCH
	 jIp5WPBy3y4GWIXdHLdP+VmQ3V9gro15HauB6X3AyoLBBYG7K+HtgQC1TDzg82UF10tEU
	 2Ksh3DJI04Q92LCs0yC3pTkIU0DKXhLnD7WFBhdxiBCzW4badUdKd30q6+QNqnNg3XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NNdPMivvBGMMA/YE6cq0OyqrKAiwo+grvrJ8rCNJDFg=;
	b=DYLvSh4EnKMx2j27Y6b3mtp8gg7Nj1r/5mvTLqh+z+p/ZnuSPyQpqrNaVHOJCJ3Dk35X
	 dOLSvt4BPPJr8yzSwk69YgPbHY1h1w7C15bIQVWCOsT6qFiKqevf6y4mWbAJBb23YPPC9
	 FDGVSQtGtPAxKn/uwnG0U/iyoKAdJEse6ijzJymL2+sh6TD4xSUEOOb2iXfZlezZOuac2
	 hW47VDYiwRN/Zc8Py0N1D2PBge2FBtvzM6365CPLIWiDJ6bLtcPyY/Ydxo+UYwx8L4/4o
	 Gmspkftx0GJu83dtmeWIrnLrNJkr+eWUv9Euz6u7Y1sEI1WnETShHxM24xnn1KQ3e4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oeAhCG0a;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBAC606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDBAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oeAhCG0a
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso14287545e9.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 09:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046385; x=1798651185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNdPMivvBGMMA/YE6cq0OyqrKAiwo+grvrJ8rCNJDFg=;
        b=oeAhCG0axRY6KQk588C27x38neaFMrOD9IKEX3qVfTm+y8Wp0ESK9Hwc4gVBNUkuYZ
         R8Lnk6kacFITNLqlkOSz+9Bbn/w3U22jkZCyPJgX55CP/TM+idK5cPcofRKi8ukM6V7T
         D03cv+rv1m7dAhfCJwH6EvxkszN9zHI3j6K3HuS8GYYjiuBpjehSBXJXTOv8BLeEgMT0
         v8TSLw8t0a2rdSNZCyaOHLqng51Q6RqqLRdXEiUzIysaPuaQQsF+3IgVbyznhX1v9xMf
         q10JEmjPpc9jMj+45W+cC7ArXCPwFV/5J6hj0d8ImiOxU0se5zNKeeOrBo87Y10xB/n6
         buSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046385; x=1798651185;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNdPMivvBGMMA/YE6cq0OyqrKAiwo+grvrJ8rCNJDFg=;
        b=F9oaqybox2p+PdxDNhIpQTKTxE3/5WRt7D5H7IkxsSOjTGNducfiQ7lbKT15K0++LU
         tqhN+T6bE4AMdxDrOo0KMIyAik44BwzGVRTFo8Hp8vSZ+9fz0ZVtoQcBOwpODp/kIp93
         Cz47lxKzft4TqFNX1I5NMwqgDT3dTNYYp4zqj65PCuMeHyaC6ODCtJ/B4zayapRlwo+L
         gYN9tCsWoWY31OJpJJLG2fitCAPEKynmrlJQN7vsjAe/oHdX+B68XFhMI3obPY9fE401
         F5kckfPYqBtwKXLGtWlavwu9VOzv3MRlNRT08sR7UbV3UxrDIx4kSO/vVhWeiYSo0rFB
         6VIw==
X-Gm-Message-State: AB4q+uHvNq04W2G1oAEW/2T48pNhFN7gK8yO8ZljpGbsk0RD1NQDXhtE
	6ym8XJAGwc3GoEuFtKyC/1P2xvKeRBzSytHQ7QAmClNEgzGutPkkq74BetzgQQ==
X-Gm-Gg: AZFdTZdEincU9XVIhA+mLm4jYXCNgHOBCx8QZwdNsR+yO4A9AGqDoHU5p+8ehT/t9zr
	dj3mcO2NIrNl78stxyhKW0UJuxGI06yClFEOfkxCD0f5eOi9GmtFFqoTf0LShj/gZdxweEBZ+rH
	EdBpm/SYL6xc4HUU/k1i4APoGrkIrKPf/ku0MDlQwPNBdMxeOBpLdNUBCsMTDmnde/qgN2Ou8Jo
	h+9vZiNqov7UzCzjgDmQ6ybP5sdDFupDoeA1eLBJ/tT84SUqLc9BGEK6taSqPzMlO0NfnPIKbxX
	V8GOyKkj3OnW7iha3RiBE9wSwq/aJUdR4NZmpP/0XkR7lcIO58Kiz59QIW7t7KBiPlVHeuX4lDs
	Ht47MGfu9hUlXR5rafA07DavChY4n5spNiXut71iC2BJgTVMdUOXES6EaFPgLDUxUrertYXU7nH
	a8MiQ5nBO5F1Pnn/JRUynVOTIMLkEVOUxv5GU9bHPgPMfXfZqo+sFfdWBx4Ry1Q0QEFd4t3sCZA
	ZU+tjaqTEMP5xbKoBk9VgDmKlLRDr1eZkMfz5ODf8/tlCkMBh9+sXrHICxD09vYihL1sXt0bKsQ
	wKWkh70bUvzn2Gs0YGe9zDnLq7EhAe5mJZeGlKmCHb9UUHrG93TLBL4L
X-Received: by 2002:a05:600c:1990:b0:4bd:cad9:6b39 with SMTP id 5b1f17b1804b1-4bdcf8d76a3mr120044365e9.25.1798046385197;
        Wed, 23 Dec 2026 09:19:45 -0800 (PST)
Received: from ubuntu.home ([2a02:a03f:a75e:9a00:698a:72fd:a24:cdd2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm356277315e9.14.2026.12.23.09.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:19:44 -0800 (PST)
From: Justin Iurman <justin.iurman@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrea.mayer@uniroma2.it,
	justin.iurman@gmail.com,
	liuhangbin@kylinos.cn
Subject: [PATCH net v4 0/2] ipv6: drop encapsulated packets when no source address is available
Date: Wed, 23 Dec 2026 18:19:28 +0100
Message-Id: <20261223171930.7695-1-justin.iurman@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Both ioam6 and seg6 (encap modes) lwtunnels select the source address of
the outer IPv6 header with ipv6_dev_get_saddr() when no tunnel source is
configured, but ignore its return value. When no usable address is
available (e.g. none configured yet in the L3 domain, or only tentative
ones), the outer source address is left untouched:
 - ioam6: it keeps the source address copied from the inner header,
   which may belong to another node for in-transit traffic;
 - seg6: the outer header has just been pushed, so it holds whatever
   stale bytes were in the skb headroom.

Both patches drop the packet in that case, like other encapsulation
failures.

Found by manual code inspection. Reproduced with a router that has no
usable IPv6 address (no address on its interfaces, loopback down)
forwarding pings into a seg6 or ioam6 encap route with no tunnel source
configured: ioam6 sends the encapsulated packets with the inner source
address as their outer source address, while seg6 leaves it
uninitialized, and in that test the router dropped the packets as
invalid (Ip6InAddrErrors).

v4:
 - replace "srcaddr" label by "set_nexthdr" (as suggested by Sashiko)

v3: https://lore.kernel.org/netdev/20261218160850.12793-1-justin.iurman@gmail.com/

v2: https://lore.kernel.org/netdev/20261212135354.6310-1-justin.iurman@gmail.com/

v1: https://lore.kernel.org/netdev/20261115000047.14669-1-justin.iurman@gmail.com/

Justin Iurman (2):
  ioam6: drop the packet if no outer source address is available
  seg6: drop the packet if no outer source address is available

 net/ipv6/ioam6_iptunnel.c | 11 +++++++----
 net/ipv6/seg6_iptunnel.c  | 35 ++++++++++++++++++++++++-----------
 2 files changed, 31 insertions(+), 15 deletions(-)

-- 
2.34.1

