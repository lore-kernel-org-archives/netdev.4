Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754203;
	b=qROXI6zXnT4/I3bLGY6zZpkw7R1tlcR7oZ3fdpsPrpQi/9swcqiYtUdKcnzwKNgtRmXp
	 lq2Xrx35mcOwoO1McPa53pBasuq3E5hHClh/u3NHqHmXMz/t8LAQeS9Gw3iy7wTfomGex
	 BmNqG0Ma5c7QogDta0VmbkqYA/kGq4gJfu0sQjBdeoCqbj98dks27NQepqh/HwKQbLYhx
	 dKryaczx0SU2otTbq7yLoh4aOm61Z1JBaPK92F6aCu/eISxjW0xB3f1x021HjLjxMg3NA
	 a/lwxU7KM67jfZbOLoaXWTrK/6fxx/ccLuuJvreie3rW2MBkJiduv1aVyXCA3BPNolg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=Y2R2Xqtpsy+QEWIoQSvw2ZyLpl9d8Dp1TRjo3GUXQSA=;
	b=pzhEHi7AtYgLl87ylB0oTSTJFScMqcNra5V0evXqBPO1ccEfEA1JZ2QSWLmR4+ZTjoRy
	 bJiW0BNXn9P9zT0rM2ec+fiXhRKl3aVvpj5G5FCCCRpau0WbkHu+5+Xi7qGpfiDQXbvZj
	 wagsrD4OP2h7IgAWjTmUkLFjoKHWMspl2fmgvXAYULVNht/qYoomPUjQoen+Gi3SGFQRD
	 T/fom0lNtQg+7Ntu4uXWCvDj51MncJRAO+0dOmphBNoXMYW6J7vD1w0WmVFbvAYHCgtSU
	 bLXM+zDyayzfRg35WtMy7k1zQd2V/26P+Q7NPmcvEf7AnNdwBw5xDMCRZ8PGq07dSKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojb0e7I5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D274606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D274606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojb0e7I5
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso71670a12.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:23:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754201; cv=none;
        d=google.com; s=arc-20260327;
        b=a0+OzV5d/TX2CNealQCmr4E/M2LF6jXZFaYrrzD/tzbFJr2iarHfkWIjRc9vv/PVaG
         rtQq7L37jwzZvZcwHlnKQHYzfrbHIwgJn4pw0zHsbvyxMJ0BE9FraQ7vpghDicEN6GXl
         A9vWize4z4uuFcg243F3XUCyXX2drXxV7J5zKS72iw+V707pGXPPJrKexFobO0yaR9Ex
         tkswI21Gj4B/DaI4s7wnK3xxCxquXYaUsD3X2rY0H1AFZfjMCZ29Dt/1PA35VGnJACfx
         /g+803ugirBmm+3WCNurZVdexTy9P7Elux8RxuZ32GLKoS+VVdxBSa8W6g7iZZpjxiYT
         9qyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Y2R2Xqtpsy+QEWIoQSvw2ZyLpl9d8Dp1TRjo3GUXQSA=;
        fh=o4Cri+MIKXXp1RHzWieRDLLE+t5JWF35naSiVAy7Rbk=;
        b=frfI3Ua3Q8TETo1GhGLf+2a8wHV1bjux+dX5txksjtbM7MgR2UfFUTUu/uyjO0oLnR
         42h8+aefh1+SVz5nDdplAu5h+M+2RAc1jIyRNctN26PuYii69qOPkycg14jQXjCKrmfC
         HTm7JqKo37JmHl0VP5WWKXe5+pCiEshyz2ImqnAgaGzDrncK2IAeWLCfvRJb0cA6uF4c
         U7Na6IsGMaLyDCu6aDgdi8eOfupFpQ6mHEhVqVP/ZeeUNfslg92+CnRjmjr6Rugpjwux
         Rz2ymQm9h675B9rrGZzErsxDKPLLXDtN8cW8XU7RCcSKAQsybAKUm0NYowQWFUHgInDa
         e5AQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754201; x=1797359001; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Y2R2Xqtpsy+QEWIoQSvw2ZyLpl9d8Dp1TRjo3GUXQSA=;
        b=ojb0e7I53BPRJfTVdmix2rJi+YQPX6ane8yaWbEDO8htcf/Kyqi5jujzX/CU+vgXEz
         l1uI25Xc372oZorRMU4ltSpSbS66QyQZXhkMmm2K9a8w9DG3c2th2iwE9RDJJVZHmX7c
         LxjSA/9EW0i12VzybAue/2mZgdKs7xK5iBRGw7NmJpIEqNBriHkEc6Xgdpql5fiM3lE9
         lxgY9wfTq/cNWypOqu2xEv6CQidB/tRdYANApqzoi/yivcI7f8RYgo9y7ikQuVk06I0L
         KG/01bu8lwNq+UxNTUxHq3R3Ef+bh9u9wbE7yAYVj4PjL2vTQJT0ExU8Mseo+Siq5NKy
         DeIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754201; x=1797359001;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y2R2Xqtpsy+QEWIoQSvw2ZyLpl9d8Dp1TRjo3GUXQSA=;
        b=bkgxI5gxidVI7JcEDFMKBYetPGwxq1ckeF5EQrDd2tX8goWSXC/YDk+yT1T0iluUGq
         9nzUhdVW3D9bZ2ad7p5i1XdMEao1og6ay1ikVaySpb/E+m7FfMauGYvs7k/S7HAxKf/I
         rJWWhdti0lGukGNa8l+zj8Ei3HQWC4ICaKDAPUoQ9sPiw/b5R7oUaA/BeCb06KeNZuJv
         ej+krIW469H+AAEKg2817lhnYIB3krxT/WW2cjJvA9GOEVee2E3yFlcht4BZVXL3zlm7
         UGNBTxAe5JQgf4WSTshCM7ZfBqXVlFzZVcDwgY9O77qQmWE/R+wWjl+xTPU6q4dffwRs
         P+Jw==
X-Forwarded-Encrypted: i=1; AL+hErEwB4vvBZ8rGAmWNs83ZHSfrYAsZZFGkmlWyzVNqZvIm1tzCVa0JfqEntQpczw8XyLOW4l9ar8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPJqvHYuucAZ8ZbI62NpaV+3z1PpChBXRmRzC3ukc+iihSfxM9
	PPJlMuruwwuRwluaKZv0m+sOtTLdhHvJpfb1c1r2RjonJIwUDNmhEbxl8XqMt4+/hCEzeSjRVZ9
	rDB01IaKcxNgiMiNxnC6YHWXdDUZRHms=
X-Gm-Gg: AZFdTZdVg62I5JvoNqUx76PblxIBQKd2t7idSpR9TXRGdhshAo3szIy3rikTvdrvFwg
	Wn3WGGarT+G3188Sx8LNH6+ul4Zk7bnDykv9gVNQJg6kaKFzFPz5ZwG4Tp/SNd60yws5/cannNN
	IGYfJw9QiZytI966bIl2INw9MnNRWro1t7uxDMviYf+2q/QsMHqRzWLi3v40bVtsQps4VlXC3e7
	pNjnr+UtBKqABsopFBiI1AjYUmD2tl3/enGOvlUbzqzdaVDL7ZHvkc7wa99tmTAn3H6LFKNbKWy
	Z1N1CCdxd2/6F3x+J90j2iAr123COXiXs3mA+Hh0cj8EjdnkvnzprAtvg0yckDl8WJcEQePNtnI
	YV5cuBsD9MakXIuJpSX/B+IsCxk28lbK0EXroJWnLuRQww8DQHbsk5L0+e0Xbu0gdalPflxI/42
	k9DEYlyKdOtswiUmktt12M68ySMwo0CiY1QErNqzigQqx9doLihw==
X-Received: by 2002:a05:6402:3716:b0:6b6:eefc:ae7a with SMTP id
 4fb4d7f45d1cf-6be5d6e7bc7mr10889a12.4.1796754200735; Tue, 08 Dec 2026
 10:23:20 -0800 (PST)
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
Date: Tue, 8 Dec 2026 21:23:44 +0300
X-Gm-Features: Aa3M54pJtJLQf1FEjuMP4uDcJamplGp-dezZWCD8jj8W3xny2HZOdea9WavyfpI
Message-ID: <CAMnMt5bGq1UOhFruA_9obEEy3JfK=A3hvk4PXEA+r8v7FYjc4w@mail.gmail.com>
Subject: [PATCH 1/6] netxen_nic: use RX-only NAPI poll for secondary MSI-X rings
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From be01738003578b8517877f4e7562bcc18986137a Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Tue, 8 Dec 2026 19:07:31 +0300
Subject: [PATCH 1/6] netxen_nic: use RX-only NAPI poll for secondary MSI-X
 rings

nx_fw_cmd_create_tx_ctx() always binds TX completion interrupts to
msi_index 0 (sds_rings[0]). Registering netxen_nic_poll() on every
RSS status ring caused secondary CPUs to contend on tx_clean_lock and
bounce tx_ring cache lines on every RX interrupt.

Add netxen_nic_rx_poll() that processes only the receive status ring
and register it for sds_rings[1..] in netxen_napi_add().

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
192.168.5.1 (10s runs + 40-packet ping):

  Test (eth2 -> 192.168.5.1)    Stock                After (Patches 1-5)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min/avg/max  0.461/0.602/0.701 ms 0.452/0.531/0.720 ms
  ping mdev                      0.068 ms             0.040 ms
  iperf3 TX 4 streams -P 4 (10s) 905 Mbps (318 retr)  902 Mbps (485 retr)
  iperf3 RX 4 streams -R -P 4    649 Mbps (9 retr)    656 Mbps (12 retr)

Back-to-back 6s single-stream comparison in the same router window:
  Stock: TX1 619 Mbps, RX1 389 Mbps, ping avg 0.627 ms (mdev 0.135 ms)
  Patched: TX1 650 Mbps (+5.0%), ping avg 0.527 ms (-15.9%, mdev 0.041 ms)

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_main.c  | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index 67d9bf69f8f2..bea714563a07 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -55,6 +55,7 @@ static void netxen_schedule_work(struct
netxen_adapter *adapter,
  work_func_t func, int delay);
 static void netxen_cancel_fw_work(struct netxen_adapter *adapter);
 static int netxen_nic_poll(struct napi_struct *napi, int budget);
+static int netxen_nic_rx_poll(struct napi_struct *napi, int budget);

 static void netxen_create_sysfs_entries(struct netxen_adapter *adapter);
 static void netxen_remove_sysfs_entries(struct netxen_adapter *adapter);
@@ -172,7 +173,9 @@ netxen_napi_add(struct netxen_adapter *adapter,
struct net_device *netdev)

  for (ring = 0; ring < adapter->max_sds_rings; ring++) {
  sds_ring = &recv_ctx->sds_rings[ring];
- netif_napi_add(netdev, &sds_ring->napi, netxen_nic_poll);
+ /* TX completions are bound to msi_index 0 (sds_rings[0]). */
+ netif_napi_add(netdev, &sds_ring->napi,
+       ring == 0 ? netxen_nic_poll : netxen_nic_rx_poll);
  }

  return 0;
@@ -2359,6 +2362,24 @@ static int netxen_nic_poll(struct napi_struct
*napi, int budget)
  return work_done;
 }

+static int netxen_nic_rx_poll(struct napi_struct *napi, int budget)
+{
+ struct nx_host_sds_ring *sds_ring =
+ container_of(napi, struct nx_host_sds_ring, napi);
+ struct netxen_adapter *adapter = sds_ring->adapter;
+ int work_done;
+
+ work_done = netxen_process_rcv_ring(sds_ring, budget);
+
+ if (work_done < budget) {
+ napi_complete_done(&sds_ring->napi, work_done);
+ if (test_bit(__NX_DEV_UP, &adapter->state))
+ netxen_nic_enable_int(sds_ring);
+ }
+
+ return work_done;
+}
+
 static int
 nx_incr_dev_ref_cnt(struct netxen_adapter *adapter)
 {
-- 
2.55.0
