Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796872924;
	b=BjtQfeE6UV3PXft37Hh8arvbO6ytJoBVy2gIuTL5pm5R4QcZzm1i5pWES8IN6btIM2e5
	 E4pJR4oXMTcnsOKLoqt5gETBbS1DSwbnpvlyHpVzVRq/L8S2+HfYQlzOtuLH6+Gq2PVHr
	 KlO3v1kbGb5PG+ur1HaFQim0FbuDuAmCRH7ksgfATZCDCTXhH4hu5FnrdU8woasbJHKpW
	 59Hw0VNy2XTklfZtdy9eGDMmG608j1GrBC8ZZwBHed+Jl/0O9Ubo3wpppHDpxWKPDUPCC
	 xYAThyO0DYm3vazwHdhhVFepyJdpaRbV1F6wYlcZleqbAfm2htyv5inBbdR+HUqKQJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=EPlOE1zQrJfApcWZ+lCpmIg8wLYjkz/t2+uQ0PMDy1E=;
	b=HUKM1f7z+S2BcfzegetYepebduDODVm9fYvBJKovBssI5Ltv4lg+G34JNYZE60Y9dovM
	 erzp4VVYmADxFYLpHERlfPETJRLqQmh4MVtXiMR4KK98O838SE+hmvtEfsjbGpDHRxlpR
	 qeYoH3j1moNqPsnmB2FK7Ei61/OjokRXf0GnvA6dcVAsuyB3ayWU4BB+8tca0d7I6tjdK
	 63jA/DA2bSLAfbzwLItMM41JwLSYwSQTdvQDAL74jckSKOFlk2FLtocon5wOHR6YHnU2J
	 vZOubBLbhcXe8V5W0UAPLEA67P+Tk0Dgo8zhq/NmtS5ntp5irqpCV/ibl2edcY7XRrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvDAcTTi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68DA606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvDAcTTi
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-6ddef424972so263381eaf.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 19:22:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796872923; cv=none;
        d=google.com; s=arc-20260327;
        b=UPJbmE1hhBvvN3rYTR1/bqoLmo8LhQ3hwYjCqnDPWeAk0iHnn2/v+t0msnbcPBLiUF
         39WMC6R2yoEeg2yzuICH+oqJsaAJOT7ZkRCfZDaOUBfI3B2TJrWM7b1ZJQIfSBuFiXxq
         Jh8X6ozv1MJb/5AjrSn9ej3MYcec25R3m04rca+/tOtqJukjboR2HP3zmAs5ytna5yO1
         aBQUQDM9RiFUskeQUeH6meEymm+e3hGDIxCnwE1/7Izkf+Ub3bgj3HFnBpEF+kAOAJVJ
         t5+uYj5TzOynd7hXBCtqGsntoEBHCqmoHHwJWbpDr7OHcXDuESHzXUsVUQssgZ1ttP3r
         OZLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=EPlOE1zQrJfApcWZ+lCpmIg8wLYjkz/t2+uQ0PMDy1E=;
        fh=JLZ2nDy2ohhpAxFrJ4KSVMjUcZnWNbDQzrCejR+R/PI=;
        b=o/QmO04VQiQPJ5wmtOWq3aYCiIMvCNU9ftsp2ZJBCrGeWMgZou9xQqF/+3E2lBMqbD
         Eg9MqDl06b1lSZ+rpiG0a7TrcDF9CwmIcjVB3EWprH/nJNFvDjxii7T5RLfzyMLPzqXW
         h8+DZzQHd1/leb3TJYoZ/9SljMITBJ/tFoLoLUrS2PajX3D8AVDNXicbgaETpuJTqCZ8
         2agrS3LuB4WBZsMQuxS/4MVputOC68KSpqpdK4hJdjfVbhsi72cHDKQ6IgrmULMWyQDF
         Kl5q5SD/HsmCGNBauNeQHvpPfZV2IJLB8Z34S7fowM6f8l8RO9Hxv/Lpx7VR3K+3BvuW
         mX5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796872923; x=1797477723; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPlOE1zQrJfApcWZ+lCpmIg8wLYjkz/t2+uQ0PMDy1E=;
        b=vvDAcTTiOzpoUCyvSmTmPP/UdKR5UebEi91Ts4cfVxW5IYAAMY1w3awzouzpwm8zHU
         kQSGbjCITF1ZTU7WJ98tp+XWINRbMyon0eVRlw59Z4CdBdsZ1YZio47xN4dvLCrOcAqi
         W5yWa6M4DUve8fctXI4rEeae2T/0LK7ypUpEZrkbC/9UoqW0Msy+uwz6avGh2mmQACCy
         90+3Rh//aI18Ib6vPbPhtlit3zjl/nSJw4ixZW+2lZagXeNfqelNMr3oroNACrip/BPd
         J15A3Q9FKobgtkwrJVYgzGW1nNnnHodUZrprSPh0VgIkWJDZpQWeoxe62eZ026uLRAXw
         94rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872923; x=1797477723;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EPlOE1zQrJfApcWZ+lCpmIg8wLYjkz/t2+uQ0PMDy1E=;
        b=Uwxw7OvTCzH9cK7J+JhSkmy7ZleqANuZJX+qS/vGh6L2NYl0vdZame8+mj8FI8glX/
         4EAGMkZ1onwuqm8KSiF092uaQiMS/gLw/irqqxu5wh7RhXXlfIVbSzUTjSupdgUvMG3C
         kdx7DKixVDjFstEgr1uVfeMzwkpsS4i3xgOSTsP79HMHA6b9Xq5JN8wyIzFduDlT2LWZ
         WJysmEuvYPUle65mUVCR5DZar4c+KcRdHMULt+57wOsTVA89v5p+MYoHj1gSsITtb7uV
         kE+uG99mR0A2MZ4mAXh5o/5S0/Ik5wnhAHnDhOAvPnL2bYn1YNcDjkp3tJKdc43Imhq9
         1Y2w==
X-Forwarded-Encrypted: i=1; AL+hErFOJh1ryG+n5likJk05kQ4fVvFZMiamHSb64ClDN/25yx1GT83zSzmx462fPQY0rnnfEv8ONLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWZLr+89NO6clyt5DhU/TrkzUYUD2YLbLA/847nXnm70YwgzVL
	G5vY2MN0ObeHeoGnPOq50437EHstJam+B0mGMGDgRUkwPu0gi+DbuwHmGCRenH5puS8l+8l64ca
	G70XwjAHecDkp+llF68CemKwOJnMyo61E0ap4Y9o52ss=
X-Gm-Gg: AZFdTZeDiRqQ1hDJynMWf804s9zXIc8R3moQlTowk1Jtg2Vy6tVygpSrBW+111QPs80
	7LGWEQkLXvaqWl8qjyjeSSfKpVURbVBtXEHXH5ZJGKI6qJ8XpBb0+rU3i12Z4K/Z5Yw88IOtdej
	KQOFP6jWF0XNT3dXziQDIa3leYjM/TnBx/3UUIi8KMQTL6IHkHLBQmOHt2c2dDtpEhjronQciff
	21g9V/KFK7pghhVW0aLgH727vILMJPDKxNFMfkZ8OOLeq99mZWNEUWrhiEE3XVQtkKqLSXP02HM
	opnknNLA507WpAeVtYW9hDXLUmj8+FUgJI6EgeGXBHGa3ZerKHePL3VsGiqVGpJsUNSDMBVkxkH
	Y/qDP//q2P6nSPlQtCRfs6279lfEs1sO2+JAf4OAbII4X1Ax6YTE2yzcK
X-Received: by 2002:a05:6808:f06:b0:572:f1d1:d6c2 with SMTP id
 5614622812f47-57f93e2d763mr4761079b6e.18.1796872922602; Wed, 09 Dec 2026
 19:22:02 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yy d <dangyuyan0427@gmail.com>
Date: Thu, 10 Dec 2026 11:21:44 +0800
X-Gm-Features: Aa3M54oA12lNqQiApdMmxgfCW4WAAxMtI1ha-1Plf5FgVc52p96kXkiaXtlX8yQ
Message-ID: <CADCevRbDr_WvspUkiwNUHOdumffa56w3iBuu8N0gKDDzfedytw@mail.gmail.com>
Subject: [BUG] net: veth: null-ptr-deref / rtnl_lock deadlock in
 napi_disable() after failed veth_set_features()
To: Peter Zijlstra <peterz@infradead.org>, netdev@vger.kernel.org
Cc: aisec@cuc.edu.cn, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi netdev maintainers,

While fuzzing linux-next (next-20261204, commit 29beb21c21ad), we found
a reproducible bug in drivers/net/veth.c where a failed GRO enable
(veth_set_features() returning -ENOMEM) leaves dev->wanted_features and
dev->features out of sync, causing a NULL pointer dereference GPF in
napi_disable() on linux-next and a permanent rtnl_lock deadlock on
mainline v7.4-rc6 when the interface is subsequently brought down.

=== Summary ===

1. On a fresh UP veth device (GRO initially off), enabling NETIF_F_GRO
   via SIOCETHTOOL (ETHTOOL_SGRO) calls:
     __netdev_update_features()
       -> veth_set_features()
         -> veth_napi_enable()
           -> veth_napi_enable_range()
             -> veth_create_page_pool()
               -> page_pool_create_percpu()

2. If page_pool_create_percpu() fails with -ENOMEM, veth_set_features()
   returns -ENOMEM. __netdev_update_features() logs:
     "set_features() failed (-12); wanted ..., left ..."
   and returns without updating dev->features. As a result:
     - (dev->features & NETIF_F_GRO)        == 0 (NAPI is NOT enabled)
     - (dev->wanted_features & NETIF_F_GRO) == 1 (stale wanted flag)

3. When the veth device is later closed (ip link set <dev> down or
   cleanup_net), veth_close() checks veth_gro_requested(dev):

     static bool veth_gro_requested(const struct net_device *dev)
     {
         return !!(dev->wanted_features & NETIF_F_GRO);
     }

   Because dev->wanted_features still has NETIF_F_GRO set, veth_close()
   erroneously calls veth_napi_del(dev) -> veth_napi_del_range() ->
   napi_disable(&rq->xdp_napi) on a NAPI instance that was never enabled:

   - On linux-next (next-20261204), netif_napi_add_config() is called
     after veth_create_page_pool(), so rq->xdp_napi.dev is still NULL.
     napi_disable() -> netdev_lock(NULL) immediately crashes with a
     KASAN null-ptr-deref GPF.
   - On mainline v7.4-rc6 (and on linux-next if GRO had previously been
     enabled and disabled once on that device), rq->xdp_napi.dev is
     non-NULL while NAPI_STATE_SCHED | NAPI_STATE_DISABLE remain set, so
     napi_disable() spins forever while holding rtnl_lock(), deadlocking
     the networking stack.

   Other callers of veth_gro_requested() (veth_enable_xdp(),
   veth_disable_xdp(), veth_disable_range_safe(),
   veth_enable_range_safe(), veth_set_xdp_features()) suffer from the
   same state mismatch after a failed veth_set_features().

=== Crash Log (linux-next: 7.4.0-rc5-next-20261204) ===

[   51.698403][ T9572] vqa_7a: set_features() failed (-12); wanted
0x0000612e4fdd49e9, left 0x0000612e4fdd09e9
[   51.815100][ T9584] Oops: general protection fault, probably for
non-canonical address 0xdffffc00000001ce: 0000 [#1] SMP KASAN NOPTI
[   51.817331][ T9584] KASAN: null-ptr-deref in range
[0x0000000000000e70-0x0000000000000e77]
[   51.818862][ T9584] CPU: 3 UID: 0 PID: 9584 Comm: ip Not tainted
7.4.0-rc5-next-20261204 #1 PREEMPT(full)
[   51.820625][ T9584] Hardware name: QEMU Standard PC (i440FX + PIIX,
1996), BIOS 1.15.0-1 04/01/2014
[   51.822281][ T9584] RIP: 0010:__mutex_lock+0x124/0x1dd0
[   51.824986][ T9584] RSP: 0018:ffa000001362ec20 EFLAGS: 00010202
[   51.824986][ T9584] RAX: dffffc0000000000 RBX: 0000000000000000
RCX: 0000000000000001
[   51.824986][ T9584] RDX: 00000000000001ce RSI: 0000000000000000
RDI: 0000000000000e70
[   51.824986][ T9584] RBP: ffa000001362ed90 R08: ffffffff8904e16b
R09: 0000000000000000
[   51.824986][ T9584] R10: ffa000001362eda8 R11: 0000000000000000
R12: 0000000000000000
[   51.824986][ T9584] R13: dffffc0000000000 R14: ff1100002e6fa000
R15: 0000000000000e18
[   51.824986][ T9584] Call Trace:
[   51.824986][ T9584]  <TASK>
[   51.824986][ T9584]  napi_disable+0x3b/0x80
[   51.824986][ T9584]  veth_napi_del_range+0xd0/0x8b0
[   51.824986][ T9584]  veth_close+0x147/0x200
[   51.824986][ T9584]  __dev_close_many+0x34b/0x720
[   51.824986][ T9584]  __dev_change_flags+0x301/0x860
[   51.824986][ T9584]  netif_change_flags+0x8e/0x170
[   51.824986][ T9584]  do_setlink.constprop.0+0xac0/0x4060
[   51.824986][ T9584]  </TASK>

=== Minimal Reproducer ===

With CONFIG_FAILSLAB=y and CONFIG_FAULT_INJECTION_DEBUG_FS=y:

1. Helper program (veth_gro_repro.c):

#include <errno.h>
#include <fcntl.h>
#include <linux/ethtool.h>
#include <linux/sockios.h>
#include <net/if.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <unistd.h>

int main(int argc, char **argv)
{
struct ethtool_value val = { .cmd = ETHTOOL_SGRO, .data = 1 };
struct ifreq ifr = {};
int s, ffd, nth;
char buf[32];

if (argc < 3)
return 1;
nth = atoi(argv[2]);

s = socket(AF_INET, SOCK_DGRAM, 0);
if (s < 0)
return 1;
strncpy(ifr.ifr_name, argv[1], IFNAMSIZ - 1);
ifr.ifr_data = (char *)&val;

ffd = open("/proc/self/fail-nth", O_WRONLY);
if (ffd >= 0) {
int n = snprintf(buf, sizeof(buf), "%d\n", nth);
(void)write(ffd, buf, n);
}
ioctl(s, SIOCETHTOOL, &ifr);
if (ffd >= 0) {
(void)write(ffd, "0\n", 2);
close(ffd);
}
close(s);
return 0;
}

2. Steps to reproduce (100% deterministic):

  mount -t debugfs none /sys/kernel/debug 2>/dev/null || true
  echo 0 > /sys/kernel/debug/failslab/ignore-gfp-wait
  echo 0 > /sys/kernel/debug/failslab/cache-filter

  for nth in 5 6 7 8 9 10 11 12; do
      ip link add "vqa_${nth}a" type veth peer name "vqa_${nth}b"
      ip link set "vqa_${nth}a" up
      ip link set "vqa_${nth}b" up
      dmesg -C
      ./veth_gro_repro "vqa_${nth}a" "$nth"
      if dmesg | grep -q "set_features() failed"; then
          # Triggers instant NULL-ptr-deref GPF on linux-next,
          # or permanent rtnl_lock deadlock in napi_disable() on v7.4-rc6:
          ip link set "vqa_${nth}a" down
          break
      fi
      ip link del "vqa_${nth}a"
  done

=== Possible Fix ===

Since commit d7db7775ea2e ("net: veth: do not manipulate GRO when using
XDP"), XDP attachment/detachment no longer modifies NETIF_F_GRO in
dev->features. Checking dev->features instead of dev->wanted_features
in veth_gro_requested() (or renaming it to veth_gro_enabled()) ensures
veth only tears down or assumes GRO NAPI when NETIF_F_GRO actually took
effect (when the device is down, veth_set_features() returns 0 so
__netdev_update_features() still updates dev->features before
veth_open()):

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index XXXXXXX..XXXXXXX 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1168,7 +1168,7 @@ static void veth_napi_del(struct net_device *dev)

 static bool veth_gro_requested(const struct net_device *dev)
 {
- return !!(dev->wanted_features & NETIF_F_GRO);
+ return !!(dev->features & NETIF_F_GRO);
 }

Please let us know if you would like a formal patch submitted against
net.git, or any additional testing/information.

Best regards,
Yuyan Dang
