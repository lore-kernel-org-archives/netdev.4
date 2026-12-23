Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021666;
	b=JfdVRgqZQ2uiqJlKi1L1PZRjvyeVWpQ+6bPc00Rrgcjf9xcNp8YEdX0NRF6+7HSnQoOi
	 vGN0msJIBty3+jotGFJOWg6F6jzOQTFVDWWZDcrLq+clnqLVherxsycyY9ljoGmwWqCON
	 jS0wZKl/5+6PK77GrVa6JxeYbYn5I9ECTy+SfHK81PJd930ZwhDhD3ngUeDmvhiOP1eBN
	 0l5b5YWBOV8GAimHJQ6ejbpgEDs/c4Mj7FD1FS9q3KaEnoaBg/8Wd2oNM3TbOAftsU/eY
	 21jOAETzc74COBJv/prF1nH3yNbldFmQ3JC256Cr2yRYCNXk2hjYZkm+eAGNPudoREQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hRcQFrJz3UNguGFFD3z4DIWSoxhtGqt/m13cJgAN6LA=;
	b=b3Scy4mN2ffjmGKcTCwIuDjLD8ykS6VlwxOEIJjrGflX6BPtEEf1h7eBiURoQ5W75/P5
	 jLVQxkjeDZ/80OSQVq9TKxMw7OeyYzBHvDaoudaPN8vX9nD3Pt209qtYbMXZM0C/g75UN
	 VC3c8eZlgusHKOEfaT9Knjs/Z9XRxSRdTNgHVMn5IKyzoDxrk3RvWgakesn5bPMmk1zJ4
	 WIuBjP7ShxoRLrwubyajffRZRuai/NMQ6l35EpaVypdbFGuaaxvFnO9I4edowXAAPpnGv
	 UcmeHVZ/pCQFx6jS05X3e1lI6Nm6vGzACh8K0Qup3n7spAJFzjGVExv85YLiO+1mBuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxsINT53;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DAD606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 10:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29DAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxsINT53
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso1961708a12.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 02:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021664; x=1798626464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hRcQFrJz3UNguGFFD3z4DIWSoxhtGqt/m13cJgAN6LA=;
        b=MxsINT53rp4uAx5aLL1sgKkGGD/D0rRZZjBxuQs+OdIv0SARoMx0Ej0A6gBOLIKtNQ
         NTrvBeq2Y0XcuIRnmf4Whm1xkvlvcN73B4N1TE3CxW+VCN+M9gQX6bS4bkLVN5M9L/Cc
         CrIOIOEBPeBb4lvAD3WrbExAEwp9TrDBYzskzyABX/JDt6SVNee67cMAjQtqZNahHC/Y
         aKTrNkVPaEE1xa2L1bNHprouvWS3BdD1o5pq4SuVNnpw+SYipgQwVCK+MtYpjKYgttd1
         ch00GtxcnZX5cHoHXX6OnbODI1j9P5LuFqtaP8kQH5t3o9ZfJNQ/HznOvHGTec9+HIlG
         M+QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021664; x=1798626464;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hRcQFrJz3UNguGFFD3z4DIWSoxhtGqt/m13cJgAN6LA=;
        b=tEZMPknSJGzQfvicdBrQfXnrRQKQHHEcuo0D3lHMO3kscXqClqs5ggfJ123ALsa8fR
         8jXH+hDDjkMwdm6D2VSp92wPSikliCcHC+OpJsoPu9eFHL23i0ML7Vn4iQ33VYkJOoqy
         9nRkvrh32YrxL6OtYienXIXD7QAkrl2ufaqu0frsSTnn3z7y2Jt7CuJN4Hk4LeXeahyh
         zT6+NyG8CNpudD7mjhjv8rdZsBPon3Xxm24HRlQUT1aS1EVj+rwblXG//qpf15kmCS43
         Vwt+e+LONOmgpzJen4YWNo3+8FQtYWlcChTIcMH+93jGO/1KrW+b3u+JknWM9zGwkM6o
         hFuw==
X-Forwarded-Encrypted: i=1; AL+hErF73vmvMiy/+i26pY9r0LeFJePCWl9phJKBMiYfNuiLrFwYRPV3OoEznRuAB2PEwEvRWwWtI2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu/ufB+6wXmgbYP9oL3NXESzI2Uq2ppCzSZ85pD/3TnbqNqshW
	ss88LttppwNCq6SJH+aFjqFgDCwrnYm//4lK+X6ftuNN9TFKFOJYtsYa
X-Gm-Gg: AZFdTZchkZ7aAwHyz/dp0jMSUoEu4RynPl014nWirZwKMomku9MM0bJXPMcAGKlvRm/
	pgwucEhXlaJerbIOhpVO+vqdTbKVCEsXE0Jl4JW6N3C6VbikmGQZrpWvnXaNwJpL7XlBbR/f3uD
	Hwp4ZMLMQ0piuLXjqwlwetkGxAGZlHTB58YfsyY15Yv/D/ezdwxH1hdRF/HMtcgGvhVOLoezj6s
	tsz71UXnY103KbzfnrN6d3PYAtQw8MdUE+x6cFb7FJfol2+3in7l51RZFUUe5gqE0g/8lcBdO4V
	19MSV4Bz1xluxK9gn0paScVnQ6nvLRD8ihnC6cxC9u3dn3RZX60Glxa5cXMVEQIja58wpNuUUxG
	88JHGSCs743WLrLLLlruA6cDFOmNzzvLI0QUce/OlAjCLmzxxXWVxStAs6r8H2sAyTr1dyOnq0b
	qDWNWxnDOHR/2FDvJ6HOkDuM4wZmwUO75j6JFqB7dGZi6zEryWFSVf30XcFg0ABL5U8RhRhoC9F
	50Lmmn9BNj5vvFK9gq3MulObyhzHfRWc7fFfd7Zm6NZY3JKgL8weO1nHBP9VTWHq++fQBIWlqSx
	l2UGsRAyCAMR6VO+dkmUgYTt4fTDyo3KDOeZjskxX+5mrXGKshrBAf4S1fF0zQ==
X-Received: by 2002:a05:6402:4145:b0:6ba:4ca9:86b7 with SMTP id 4fb4d7f45d1cf-6d2ffabd41cmr3154721a12.21.1798021664440;
        Wed, 23 Dec 2026 02:27:44 -0800 (PST)
Received: from theodors-laptop.. ([5.255.118.7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44824a0csm3474125a12.20.2026.12.23.02.27.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:27:43 -0800 (PST)
From: Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	wireguard@lists.zx2c4.com,
	Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
Subject: [PATCH net v3] net: free core-allocated per-cpu stats after priv_destructor()
Date: Wed, 23 Dec 2026 13:27:25 +0300
Message-Id: <20261223102725.383490-1-theodorlarionov@gmail.com>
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

netdev_run_todo() frees the core-allocated per-cpu stats before calling
dev->priv_destructor(). A driver that only quiesces its datapath in the
destructor can still update the stats in between.

WireGuard does that since commit db2952dfbdf1 ("wireguard: device:
leverage core stats allocator"): the handshake workers and the peer
NAPI instances are only stopped in wg_destruct(), so update_rx_stats()
can write to the freed per-cpu area. This use-after-free corrupts
whatever gets allocated there next, e.g. a fib6 route cache:

  KASAN: null-ptr-deref in range [0x0000000000000118-0x000000000000011f]
  RIP: 0010:__fib6_drop_pcpu_from.part.0+0x103/0x310

Free the stats after priv_destructor(). The device is still pinned by
the kobject reference dropped at the end of the loop, so this is fine
even when the destructor calls free_netdev(). No destructor frees these
stats itself.

Fixes: 34d21de99cea ("net: Move {l,t,d}stats allocation to core and convert veth & vrf")
Fixes: db2952dfbdf1 ("wireguard: device: leverage core stats allocator")
Suggested-by: Paolo Abeni <pabeni@redhat.com>
Cc: stable@vger.kernel.org
Signed-off-by: Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
---
Found with a custom syzkaller-based fuzzer.

v3:
  - free the stats in the core; the wg_stop() quiesce in v2 left
    packets on peer->rx_queue after napi_disable()
  - v2: https://lore.kernel.org/netdev/20261215075220.973519-1-theodorlarionov@gmail.com/
v2:
  - cancel the handshake workers; v1 flushed the freezable workqueue
    under RTNL
  - napi_disable()/napi_enable(); napi_synchronize() is a no-op on !SMP
  - v1: https://lore.kernel.org/netdev/20261209100126.123746-1-theodorlarionov@gmail.com/

Possibly related syzbot reports:
  general protection fault in __fib6_drop_pcpu_from (6)
  https://syzkaller.appspot.com/bug?extid=1e7754bbf472315fa1e2
  general protection fault in __fib6_drop_pcpu_from (7)
  https://syzkaller.appspot.com/bug?id=2faf8b62933cd4c2221c6e1babc5cc0a2f3c00b5
  general protection fault in __fib6_drop_pcpu_from (8)
  https://syzkaller.appspot.com/bug?id=720b4a284d4d0cd43e38c0b918c21038cf8b5b70
  general protection fault in dst_dev_put (7)
  https://syzkaller.appspot.com/bug?id=780f554e4d489bd0205400f9fcfcd4f3d7b4e5ea
  general protection fault in dst_dev_put (8)
  https://syzkaller.appspot.com/bug?id=ac1d140e92ae45461c3d66eae7bb4df980be0d7b
  general protection fault in wg_packet_receive
  https://syzkaller.appspot.com/bug?id=508816a33dbf17dd721533884e51359373912e81
  general protection fault in wg_packet_send_staged_packets
  https://syzkaller.appspot.com/bug?extid=74b619ee17a93629f02c
  general protection fault in get_work_pool (2)
  https://syzkaller.appspot.com/bug?id=de35c5142a1ab96aa894e0e461a74cff9ea38c5a
  general protection fault in get_work_pool (3)
  https://syzkaller.appspot.com/bug?extid=4e0017337d722bcb26a9

 net/core/dev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e415ed..2b56dfa5170b 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -12183,9 +12183,9 @@ void netdev_run_todo(void)
 
 		netdev_name_node_alt_flush(dev);
 		netdev_name_node_free(dev->name_node);
-		netdev_do_free_pcpu_stats(dev);
 		if (dev->priv_destructor)
 			dev->priv_destructor(dev);
+		netdev_do_free_pcpu_stats(dev);
 		if (dev->needs_free_netdev)
 			free_netdev(dev);
 
-- 
2.34.1

