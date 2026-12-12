Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083660;
	b=xF4l954zDmcVqvyLPOUBIJb2sVi5OtD1QurN+a/ZRp1k9MJgdSs9RDrTfTBeAjWGAPn7
	 0ADS4br6OU9WUMDlIDJdm9aq0Fbh0A1U+fhoddrNHc/WUpMbrofJVddugoMQn7HQ1Zbc6
	 TflwPwRUNwE6xNeMNHReVKggWuM1SUcTARLZ4iXMTrK9P+gbsKe/xX/OVy4EfUS2qooda
	 BAms7y6frXQ5oDWjpHBKdvHrOqH3DKl7wQQecmC0PmN2v+h0tZNU645a5KQe76R/2cN9Y
	 ahTGsnmCjOHHLS0MOKWkE9fQ0Lo1E93MJI6soxgyakfRqh2sngxrHcxqrvJPSKl8q6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ks1qhaLnl2J0fs0HqKI46QQl33CRruFeoIfR5N6IlWk=;
	b=mVEwx0vVw4OOgNkKLwJm2G2d6Cc+puaqt65ctu8A2hUpKxPlYhNxdX7yJ3IEcVer5wro
	 IBKbwQEBweimGK5UPCEkF/5MDA2Vi78jD8KdIHbPx/6AxP/MAYAOZgozHkRQkX36HKyuv
	 IpHYvaH/rTvHjJ+d+7Hbis6CqT6U1NtxhcbGxCwGLxMMZRHBzUNQkSB0+7bEjQ4v3thgJ
	 Mfg5n3yJ9SNpxexxqh+vqGcI0ejVvICLrJ0Eb9MiiRB4ncpA/quSmj0YhitSmlUpZW5gK
	 PahjJlmyUanPTXksCDwVbKz3KfKxj4a/QI8eFehEatNdMW6QCz0vMDpRyiGPh4xjwkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USjPpM4G;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874C2606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 13:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 874C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USjPpM4G
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so14773725e9.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 05:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797083659; x=1797688459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ks1qhaLnl2J0fs0HqKI46QQl33CRruFeoIfR5N6IlWk=;
        b=USjPpM4GhALFkz5N1T9tkslQB1vwH6KIa0VwAVPw4RFo2rHdN2kVKRGeAbq8KGOuTd
         aIttQ2REiB130BlSs+AgtO/N8kTKsbborTnyT2Kd/Aou33nKyvaTi6cxBbfG0cY3zFXt
         betw1PEKwjr4znKYuo66GJ3V+0SFeijOCjZwDUPjh1WWd24zXvIfPDHEw8Z8alTbhCWA
         YmECeK1NjOX1/wuC8i7wrAMu8MfFCeP+IUExqYJFl+g5wPJhJ1xM+MiSNTiN7MvzGbF5
         JoocN+1j24HxP2gTo9JpQkrw9/XMeD4Vcsq6Cv2GT6o9bd3H2kxy1PgpPo/xq0q3ybd+
         WMog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797083659; x=1797688459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ks1qhaLnl2J0fs0HqKI46QQl33CRruFeoIfR5N6IlWk=;
        b=eHH7A6vmRJM0RgLfbbGpuJGFrIrDrXgqNRRz9xdyjBfQaJ1hN4+WIVTp54YCWu7AmQ
         yO8Tpt3WmWMoEgDQRd5OUAKIr6CIVRpGGNF4zvRARPCo9Kjb8RNnFUwvZG8uhJgp4j5S
         FyW0VOV0ENcW4wSUmTGqp1Meguihrcv29JJGjuIDgmGqIlz9pwwkmzIWqxVxvhk7hrZI
         cp6VIWRp0xPbDB9p/oaXCQC4KVfpcoMgvBmmCoJzglwmyZFpPkGI6rSOjiXAyrqtErKt
         KFwluKEtFMEhXFXrYT9pRwy1hrOc/rkPgeZr0dsMRCTE25DJQPoWNe16fwQ1Z3WEtDRg
         EGUA==
X-Gm-Message-State: APuU4Z9Yqmsmq61ZR9wW7s6fi7EmxRXzu/VRcBXVqxEuJ71ZOH84Zz6p
	wSIZU0Z++CT047LZxWtk18ePwK/R+v50SwyKjuX5LFREu7IIzat4lcI7WcL1cgXR
X-Gm-Gg: AZFdTZeRX0sQefKhlBaysOazo9gRdq6vuox5MaDH4KdNNxzrcJhC59IKVCAOYceSykC
	Sxn85c6th7bbGRRufTlIS7AMyTezdHCif/2VrQ1w8/Z9pCr24xjn731hklkP3PUMevYjOb/hnbA
	H2kTDTTZB0qobdHiCXcgvL/QBhHCgTcZROlEP6pqKy3AgIa7DDX79LWIMa/7S9f05XMlp04AsKW
	hgu0fkhleAkDayeiKzrIUI+dRJN6Oy7nLvl0dZfn1YnMOZvf7YLY4JQfuNT96+8sLea1f6jIA0A
	me2Q3rLWLA7gmb0NQxR+2fc+pr10Bm3bjyqJDAppD3xEEkiuYng/GMrcAwMk+J7awBgfb3ESnev
	3o1z+YqhH4ucczS0199XBFStDzWCPvFS+1Bjxt7/2ijLdFRATy8Gmnd51HOnCZ6D6zFxuurLhd9
	ZNvn8gbc8FRJwrCE5rUoBNA4ppZdo0W1rovzqNMn412rDRCzXMB13evmXtO24mORf2NSTkgOkuE
	mvWMb+cAlBPbrzJ2PhsbkgsIGIcNwtO7M6mNwKQHZmr+vLZNjUatCjR4GuqkBFnhJ0lxOU6eMR5
	h9SIXOC686TyLnpdnR4L+Nls7qoZJFhTNivBDg==
X-Received: by 2002:a05:600c:1d88:b0:4bc:1cb3:ce9d with SMTP id 5b1f17b1804b1-4bc368bb699mr23381845e9.35.1797083658691;
        Sat, 12 Dec 2026 05:54:18 -0800 (PST)
Received: from ubuntu.home ([2a02:a03f:a75e:9a00:55a6:84c7:14c1:2068])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm100643295e9.11.2026.12.12.05.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:54:18 -0800 (PST)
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
Subject: [PATCH net v2 0/2] ipv6: drop encapsulated packets when no source address is available
Date: Sat, 12 Dec 2026 14:53:52 +0100
Message-Id: <20261212135354.6310-1-justin.iurman@gmail.com>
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

v2:
 - seg6: select the source address before touching the skb, so that
   the BPF callers, which return the error to the program instead of
   dropping the skb, get it unchanged (Sashiko, Andrea)
 - mention the -EADDRNOTAVAIL returned to local senders (Andrea)

v1: https://lore.kernel.org/netdev/20261115000047.14669-1-justin.iurman@gmail.com/

Justin Iurman (2):
  ioam6: drop the packet if no outer source address is available
  seg6: drop the packet if no outer source address is available

 net/ipv6/ioam6_iptunnel.c | 11 +++++++----
 net/ipv6/seg6_iptunnel.c  | 31 ++++++++++++++++++++++---------
 2 files changed, 29 insertions(+), 13 deletions(-)

-- 
2.34.1

