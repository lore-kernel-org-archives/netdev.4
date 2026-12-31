Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714751;
	b=iSFRtKMncXjus7wBoAaXZzDYuUgvgW8/Am0eY4z5gm8Q8cwWdLFlBPXRYVht7cxxV0jd
	 NUckKNBlfKCWi4hBxI48fgLSUszrfcosTLloHOooGmJgyeDVW8MfQvHJoAKRllz3GDlVg
	 aNvRLzogB/HepB3fQfbywpPCv4oUWGxZqb0+ar4v/kbhOVRTHHN8VQk2M1IWP2+ux7WcX
	 rOrJN68AaqZ5xtNkHQNtIflEDbKYlmixqLyHS9XlWJJcIF1ZMUPrkrL1v1/B2SKeLcaj9
	 L/OqHq14Dmho3JZmjyeSHKinZzoV+0l23cgWFBNLPtwUoOz+LaHEoLrK5OrV8J5q+bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XydKQWYbd17dGz137iB9b1u/GvVTU+HAECzuymYSGV8=;
	b=wh2OeQTyrjZC5OdxJUOCmn0Pc3e4E1+6+8poJXZ0/C0nKyHlerUtYe23bjejFHOfA6IC
	 JPYL27TRDaBKDUFnruG2qF95PCFDyQpw4kty2Tm6pOg6Kbx94jiCr06+SizSNGZMBqST1
	 jmSsKKq/JodytNIrUj56VKhDnuISAh03zrtyslYt+6U3F3euMlA9nFg/oxV5x7RMkK1hD
	 f0/aZUA5d8a90efq/CY1vt6cv3MK3Xh6aVW4+BA/tbKG0EeMgL5FcuerfNYYvZU6LjFZ8
	 Ve6QvP5B1+c0KN83gNI2XxBJqwnhQRsnK0Haiy+DAUt5pvcyiXAMHGuo6PNwDQnEekA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xVN3Ck01;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AF9606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 10:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7AF9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xVN3Ck01
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7309e15a4so64838075ad.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714750; x=1799319550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XydKQWYbd17dGz137iB9b1u/GvVTU+HAECzuymYSGV8=;
        b=xVN3Ck01/QVd90bJZEPmZZU1poYgWnQh3XnpgB6DYHiR6GEihRp4MYjj9B91yrkSlB
         vPcQhqqEXwtDchPAf2Zgyzz03jkuhn33+HI1pugeclTDNkjFLUuJL/nj1EjNZBw8PuMx
         Zg+IO2a6XM9/YfLpiLHICN+PauIp4pmYkWIstSH4+96aZGdDRKA1U6JrlCwvPflkshPW
         m/F5VLRnvKLIx7oOY/K2Cu7FMN9oeMOtm56/62NN3kFLXNyO+rXbkQK39ig2lhYoMebB
         sognkGRg8EK0WtT9HOlxNNQerL7y2a7Gk2Q1PI/f3KdUkYSs1TO0Z8WQiTS8I3w0GveN
         145A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714750; x=1799319550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XydKQWYbd17dGz137iB9b1u/GvVTU+HAECzuymYSGV8=;
        b=iogtdQo9/tn1XVSTj+S8T0grxjtFQ9ipxk2OEogm1Wj2FwnMhOZilWmtKBP6lUde2p
         712LzenJeHp9Zn88hAqZyRJvzKuQVbSiUOPoswJPS+GR0d9Al0k3nlbTg9KaHx/XSvEF
         ZQ83szG0SQ0uTDtctHLjyjpW2+PUXb9LnM/eTrC7A0ayu6g3HbT1y8xK3IVg8Ys3cS9k
         4hI7OfPT1V7iBPwNbjt/YZDD/z2njHkrg+i7dBfEOieKOK9mNLSYhtR4+NCBzzZFsdrc
         oHpNd5ta+Q+8NwhIKCCr9razrDZUYuK6rzp6ZRPo8oqy0LxfZNr1P38D+prgRezdqmn8
         sEMQ==
X-Forwarded-Encrypted: i=1; AL+hErFlxNglAK+1/fDAszeIGTQmgEEoM6UtG5Nn7XYJujVk8UnH+Floel+A7nGyrN3UzaP1PgRUae0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuJqf9GLs8uN0qAZktVfjPBMeHHP8o9tIrE2aOhzlOlNIEaDcl
	cZuaHlqKW/u4QTutshnJAasMDjhOMES5uwWqVPnil7hGXLY3XF+MFjJg
X-Gm-Gg: AZFdTZcKTQ+FIfh524q4zP1zF4LU4vEQUU5bl6w6BwF/o2lzyian1qJ69UlorU0tQ+z
	4fVqcdFjsIR4gv7Tu+ljd5hyszB2EjzfPGtR9x5Ws6Wz03yspMIMT9Put1RCESOgI0yIY7TJ0qW
	csc06ygBxY00TP4PmiALjzLBuWuDB78QOHX2SWdMTdVK/kq+hjTVrj8hNZJS2HuIc1/SnzDJPjm
	U1+b1awVhsjf+ldldtSbZVFJouC9Xcax8Xlfh8hsLYROzVtguFGUg5JRandHje4h3dW2lpahnY8
	tvOCEizniRuOgOuxFpY+A9CPcKjx7fDft/SOwsBCCEsV2eKYS8OpkXosEZCHM/L76NdEd+LSxxr
	dvnaT1qc00FTQMsjtXhnBBAPVWjodLf71ChosWDCGs4f+g4w+1ufHACf51RfNYxGG8wHA20PLtW
	kPWk7CLreCM13kOdRQ0KOQPnlsudx0Gbo88AIQ4erzQc8zkPJMOIoO22ZRHWH3dk0+Rzp3KUZhb
	ZyFnxqf70XNK2LBNCvhN4G50jK6LYJ8XbVYgF0QcWEsf1AxKFBWO0eVcvLjO4c0tZ/OBeeKeIYR
	3ZzTX6d6n8n26dVu1vkgxqeFuXsrCpzXL57EObDVuFJRt54acFLYZrNsqFAJTPWO6w==
X-Received: by 2002:a17:903:19e5:b0:2e7:4a2f:68e6 with SMTP id d9443c01a7336-2f772375d48mr264322205ad.39.1798714750321;
        Thu, 31 Dec 2026 02:59:10 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm248742355ad.60.2026.12.31.02.59.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:59:10 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Vineet Thakran <vineet789thakran@gmail.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>
Subject: [PATCH net v2 0/2] net: fix use-after-free of sockets with IP fragments
Date: Thu, 31 Dec 2026 19:59:01 +0900
Message-ID: <20261231105903.1151-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

Both patches fix a use-after-free of a socket. An unprivileged user can trigger
them in a user and network namespace. The first bug also reaches the host from
a container that only has CAP_NET_RAW, if the host sends the packets of the
container through the ct action of openvswitch.

The IP fragment code assumes that skb->truesize is charged to skb->sk, or
that the destructor of the skb does not matter. This is not true for skbs
from AF_XDP, which have their own destructor, and for skbs that went through
netem, which only hold a reference to the socket.

Large pings through a vrf with a netem qdisc, if conntrack reassembles them,
also fail with "No buffer space available" without these patches, and pass with
them.

I sent the reproducers for v1 to the maintainers separately.

v2, mostly for the Sashiko review of v1:
 - 1/2: Charge skbs with sock_efree() through inet_frag_wmem_reserve() only,
   v1 went past its limit for the last fragment
 - 2/2: Name the commit that is needed first in 6.18 and older
 - 2/2: Add the tags of Vineet Thakran, who tested both v1 patches on arm64.
   The code of 1/2 is different now, so I did not take over the tags there
 - Decode the stack traces
 - Move the notes about the AI assistant below the --- of the patches
v1: https://lore.kernel.org/netdev/20261229015145.221-1-sbfmt06@gmail.com/

Minjun Choi (2):
  inet: frags: fix use-after-free of sockets in reassembly
  ip: fix use-after-free of sockets when fragmenting a frag_list

 net/ipv4/inet_fragment.c | 21 +++++++++++++++++++--
 net/ipv4/ip_output.c     |  4 ++++
 net/ipv6/ip6_output.c    |  4 ++++
 3 files changed, 27 insertions(+), 2 deletions(-)

-- 
2.43.0

