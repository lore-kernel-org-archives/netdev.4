Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795888130;
	b=XttWiC3bFHMjS8E4nPFOCTeyqYpH5LpkVym021O93mOwu5G/NE4IeZYlQUa21bPFD4cS
	 jTvy7fi4K24+uvt3pAgk+vsQOuzVuvaKJ/PxyB0nwx/se2vHIaj8mBYMTWfEjM1u9epvp
	 J7BNXXhuauebB6UqCYgprvkOW9NzI2U9VOSKSRdnmwuTAUVlt+RzBbRpmQySLb/lnbQXa
	 41iT8JTM+k4ggnS4I0+++8iDoLTHqp4w2GMiDRXC4GKbXrxqkjDuc19lzfgm9x058t9sK
	 Gcu3dpgUpjfPyVX+THEU32bnUT2I0RcLR92B5RCqcpg9oTh1li6t3/nIrlU7kRn0P5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RethgyWzZKUaaBLDigRhJl2C+qI6HoWdotPiSS9zJJA=;
	b=hYB/l4Pp38JzV1zX3USiXELNZT5hcs3vlTBBa1E6iGd8T9KPoEG1XZX2z3xnhAX1BhdR
	 mHGJpAiYUYu2L7Oo/BTJmuZn06iboy5bkZ2GjHv79/OxxYXpPtjCgs2Cv00coXIyKcDsR
	 1GUVZgJ4E5bCZIv0IjHdzxZkTGBFPkOwae1KtcORR+/wny/EtOsQfAkBCK7Qc3cGbzlIc
	 +2D1xlNvez1SKM2AigPCX/PepyiyiljpeLIGahsuRpz/oF//GuNJyXn55uLoyn42zbfc3
	 JfBHP5AhhZo4AHOdek9lV6PoV1sSZUyCKm25zMBcrWRswNnh7ZMww/0oWQlDeQhG8mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxN1YbgU;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E0D606A31C
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 17:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E0D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxN1YbgU
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4b9ba815bso53418587b3.3
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 09:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795888129; x=1796492929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RethgyWzZKUaaBLDigRhJl2C+qI6HoWdotPiSS9zJJA=;
        b=HxN1YbgU1K0EQTF+ri6gTcqBFuTcmA8wcNMkUyMoXz44Pk0eVFX6D/b2s0LbFKXO6o
         3YWw+A80BfFDd4exUxyuKYM81BKkouwZKZOIajZAoIWdTx0H3X8Y+YfwVgNNU8hZFXy+
         4UcMcsDZudQfiSYptlUMQiCh1SNPvgwa354Dk7p9JapyAJFciq+O37rFMLjAKkAdHG6g
         ZuyyNix05p4bsq5uJ/b69B9DJ8gzzJUFftynohZMhsQIWyyHus5luX4uaTXlgeHtP1pr
         vDc1kadZhHcbBbPyBUNf5yjMZqSK4HU1Lw1YXIF7duuZ4twphbLZWZn4LrcCHYf5K7la
         K2DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795888129; x=1796492929;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RethgyWzZKUaaBLDigRhJl2C+qI6HoWdotPiSS9zJJA=;
        b=Z8UzKKu07jTr6ikTBpch5O9NQGnn4kEkel+BpeR7qPQW29Kz+3SGDZEx9YROozLB91
         vcRXCWwx/tbe7klxg9cs3PBlZYQ4uVs0x29sQBnOVHp60EcawhIwgsESZ+Ty8iYIbiou
         YPCpU6S+VgTvneUAlx9C253Q+2YJBkzip3N1DMgjKnGWn3deCxqU44q3w9gyf50aS/wP
         wR33J4vgY7MhT7jNMtvMUDwddrMxMeShVGgALtxHvyocm4USHHHyJQ+DpymBhpbVUue4
         5OqPcrwQdPsb6rsCNa6fRXIvpBdUrQGh4S5Mb7zEP+AYDBEg0APdh0l69KlVtAHZnd5R
         dR+Q==
X-Gm-Message-State: APuU4Z+FQ6CNmh+OMpTNcaWJe0XFkNzDQ83YD6nHHWVZv+5ku11UK1jh
	xZPU7xbJZ9KG9OJNtIMezmbIPsaGklcLw1KiVrw3vgSodB8TG5/cDFYO
X-Gm-Gg: AZFdTZd7TbO8DXKjoEnrHIMMc1tjsnwkhxnXFqc2uoSchXTpQywGarHLM2BjbjIbAYb
	FPA/oCBlJntrai9BArEaF3K+GbsqoioZIHKyoBl9vTp2INdE/XHxJifNWV9fxRwa50LNFMprp3k
	a89lYCviKKn9Esz5VxXTALaVaVUpZQ/GcDTShQzQbrEzhgFQP58/Zrz5XHoG6nPkc8INNPKMT18
	Ljdh1y+tWVI76tVzEDlqeB556lXd3EOi7hmo3V2Bvvb+7QlPsQD10UkYGbxpMB+BoDlnZhpkvYG
	2K5fyCdeH/+cyZVmVaCJuxHi2oIAPuUriZq5LBwCUzET/X9gwhhk0FLjr9weCOFeiShrV1zOuys
	YsM78d0ZAwznk7f+z0AmoueOZf/7Os4SVzkdW0kS1gucdiKE0D7FLbGOT7ZDjhV8f3VfWDOtEqj
	39LAOytVJVSYy9A8SLDRy+aP26b04Yy62LVv4pxzYtJ0dLY9H1CukIeaq1pMZpo7Zss+2aOwTTV
	6vA3mMDIlpbFyZ6LtIdv4Wuqwpx7HTnR2IWolnD48jFCdrthHBZZ4ao9ODM7U/LThvCGhPO3/ti
	wrRD6s3pGvS1Sqahw4z8DeVhE4gd15d2FvEnm9hl6+AjEXvxsis1
X-Received: by 2002:a05:690c:a0ae:20b0:8b4:d621:8849 with SMTP id 00721157ae682-8b52043cd88mr95023447b3.15.1795888129439;
        Sat, 28 Nov 2026 09:48:49 -0800 (PST)
Received: from VPN-156-19.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202c089dsm107438967b3.22.2026.11.28.09.48.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 09:48:48 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Simon Schippers <simon.schippers@tu-dortmund.de>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Dongli Zhang <dongli.zhang@oracle.com>,
	Yuchung Cheng <ycheng@google.com>,
	Al Viro <viro@ZenIV.linux.org.uk>,
	Stanislav Kinsbursky <skinsbursky@parallels.com>,
	Sridhar Samudrala <sri@us.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>
Subject: [PATCH net 0/2] tun, tap: fix use-after-free of the socket's file
Date: Sat, 28 Nov 2026 12:48:42 -0500
Message-ID: <20261128174844.53113-1-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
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

tun and tap store the opened file in a socket embedded in their own
object, and never clear the pointer. A packet written to the fd keeps
the socket alive, so the socket can outlive the file, and code that
follows sk->sk_socket->file for a packet still in the stack after
close() reads a freed struct file, a use-after-free.

With tun, an unprivileged user can reach this from a user namespace and
turn it into an arbitrary kernel memory read via nfnetlink_queue, which
reports the uid and gid it reads through the freed file's f_cred.

With tap a process needs to be able to access the /dev/tapN node to reach
the bug.

Patch 1 fixes tun and patch 2 fixes tap, both by clearing the pointer
when the file is released.

Both bugs were discovered during an LLM-based code review. Reproducers
for both: github.com/AgusNicco/tun-tap-uaf

Juan Agustin Niccolini (2):
  tun: clear the socket file pointer on release to fix a struct file UAF
  tap: clear the socket file pointer on release to fix a struct file UAF

 drivers/net/tap.c | 2 ++
 drivers/net/tun.c | 1 +
 2 files changed, 3 insertions(+)


base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
-- 
2.53.0

