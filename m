Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052752;
	b=vJ1SyI5exM3q+8NFuu/ogKpr+AdTiurGeDntsBfleRG/pgQaQNsM85CBBq+ft/yfXp/q
	 5CUHYbzpJMmBNK1GxqLuX8Ofs6Up2N0IJ6eYKPbt2Gps6eDYQ5QRSvFnfSvszhlv1KI+f
	 urqnhTLCrg5IADIJwaloev1PMKYsyrDacqWVrkFRPwGmiB3jfmV7mwUj4JWhpFSLgTlAm
	 FRTaK0FXAqf5ErWo6xcMtNHCoMEz6QrxptKiUExyib+qFP5XmSj3Ms/dvQZj/bgSMuEap
	 sv9NQ7nd1GvrqIxkW7/lDrlnuSFmKdYR227nGoL0GmpGcsXUF1LCx4iB7Saq3/MQprg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ouw/iUATfdsafEuwUbo23+ECBG/bHhY6CarT6AOqX0M=;
	b=SOown47XZOrytDWa00VRvslOCsqZ0Ekw7ZkZidhkmjHqTbqrOOx82j96FuiQKuC7KrIE
	 D4uF6ysseMEcWg3Qg5i3TTHz5I7wmaVd/z4rFnNMEWZvJdGlhW44Xo+4aCZ7hzRk7ZioB
	 33GL5x4STZzLRyGJ3Q1MB55sY1OwGUGdPb4kK/7Ja4RrAzfaY6U4cSW0ZF+Ii1GXAIWhG
	 cJqKDRPVvMy0ILzyahAUiwsLOrq9mg8xb7OH0sffEYyiHWr53OEmxfdkaYqAE+kjVo7rZ
	 azne5H1oMI35iwEdjssepo3f/NZ93jNhmBd9Vf5Lu0MaQRuD3E9i++jDS3PkUSL8TKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=NL4wFVbv;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF735606A33A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 19:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF735606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=NL4wFVbv
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1423782c88.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 11:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798052751; x=1798657551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouw/iUATfdsafEuwUbo23+ECBG/bHhY6CarT6AOqX0M=;
        b=NL4wFVbvwfgAwjai3aOWKK8uC1+DdQZPLLsLhQu30D1ZUhAjTskQqumPUNJpey7K1x
         eJ4f4LpdwcxOTIH0oWk9tGwIOEPNtRqnOtkGs+4lijPSnc+je9J07od7UCBdFg7w/IPY
         p74bFovhY0WW9vHuQs9UBs5Q+tpOtegKEyngximdCfnJ7VWOvhMgufcS0DwQIXQqmfNc
         4pun+QMp74I9U/KCLaIxQK7TSkFM12Xu6/bgU4opweKJz0p+gFjMagDDZCGdl+74KEv6
         SJNu2u58vrXjJS9/jGCbS/+s/TNGgfqDDKso6gT7+Tck+NQIltRORAKCkr2SoZqDJeHs
         0zhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052751; x=1798657551;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouw/iUATfdsafEuwUbo23+ECBG/bHhY6CarT6AOqX0M=;
        b=zTHH0+t63PbxgTI/F0b0LjlkWeXoW9MuRCsDqqTu2ZowFTbqi2HwlacpozjAh0lba1
         FNv92WPJgfEkH4pJIys/WYZorKhCyfGbzKbeHRPz2Aog6zuC5mBXUOi+Fxosy4/lTr0X
         4qt2WBnAqATipIV46Ba1CJjZOixapFWVDrux9caUfB/X78N9ruUMmS9nHi9bXtxqNWcv
         Jl8lc0nY0J7vi5poRkxoWChnuSn9gE6vFLm6dVzDCDY8DUYmcFDQp+4m6OBmCsv1e+GA
         dkcbQl5vjhkQ4Qd7WCJVRUODUR6cXz69PCUUa6v/IkPhijL8PNjuCORnkPJ5/gPxSrMi
         nBZQ==
X-Gm-Message-State: AB4q+uEMDLQhcNaOMATVZxG3gcfFvY3ZJ5UKqhQPnkdxB1dY+KokFDJR
	+JXVTWtjRcjMmAEARZgAVbnGBXtyBJKXpi8MH09e8k+D+Ik5EKdlVK/iMiTa9pp4Xg==
X-Gm-Gg: AZFdTZfFn4qbqQHYYoATqCV+YlQ7+gQf/VdTs1moeW6RMEWBWf05oS7hW1ts5gpr3X0
	hBZKEL8oS9pu46ZAUFQljbThQTj9AZmO2bra2K+kxGgZhgyp6yBKPnYTK5TQLfQ0TBx8IdvF1Q9
	NKFk39mNZnyLbWAQ5i7fgj0gjfxwq0PYES11M3nf/ZA+LG6gwqcHLCjCVKmB/H2/HTTkKQy6pQt
	ilmC4tDKAfXlvJJPwN5OtBNeIQG7UQ64OZW37RINNKh3e7RuNUScl46kyFwcRvkQT54LeQlxHh9
	QJSC0ZUYlrfD42yMaLrLQxhderqZ5aNiOxO5TLjrBBy+nXrLojGh8qQi88Pqih41Izm9SspLahp
	vhrDDjtKyuH5znFgw7xTUU7fcTJv+kR8chBaaHC/iJuPlLaBNzVCGo9VydhFpkEahYgwds43VdH
	10OQjv5PRaoOAM+x61vjFK9hRor8dod/QkyWnvYdtaj4qXOiDkTbOXAies4kGEBCoBjjcjKoF8O
	uUIdsnpXaqppwi8CG9wKqE5mGPuIKfSK66hrVTdK9UbawiTwz30+BAIRXYWL5aagepglQEgzTq1
	8cwZT6EOmg+Qa7FqmMB5DdgBJLVEkjZ3SxeN4m4k1L63eNa6HQ+5OX67/fPGsXYGnELkz46P80F
	bVM/03etGHEc=
X-Received: by 2002:a05:7022:787:b0:1c6:a641:1b77 with SMTP id a92af1059eb24-1c9b8c29458mr8232846c88.25.1798052750613;
        Wed, 23 Dec 2026 11:05:50 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm33549349c88.2.2026.12.23.11.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:05:50 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+f9eeccae9ffdde11@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: virtio: fix out-of-bounds read in virtio_net_hdr_tnl_to_skb()
Date: Wed, 23 Dec 2026 12:05:48 -0700
Message-ID: <20261223190548.3010183-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

inner_nh is never bounded against the frame directly.  It is bounded
through inner_th, which it must not exceed, and inner_th is csum_start,
which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks against
skb_headlen().

That chain breaks because the two ends read csum_start in different byte
orders: here with the caller's @little_endian, but the parsing below is
called with a hard-coded little_endian = true.  On a big-endian tun
device the two differ, nothing constrains inner_nh, and

	iphdr = (struct iphdr *)(skb->data + inner_nh);

reads up to ~64K past skb->data.

The tunnel offsets beside csum_start in the same header are __le16, and
the UDP tunnel GSO features are above bit 63, so a legacy mixed-endian
virtio device cannot negotiate them in the first place.  Little endian is
the only consistent reading here.

  BUG: KASAN: slab-out-of-bounds in virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
  Read of size 1 at addr ffff8880218a3ec0 by task exploit/198
  CPU: 1 UID: 1000 PID: 198 Comm: exploit Not tainted 7.4.0-rc5 #32
  Call Trace:
   dump_stack_lvl (lib/dump_stack.c:94)
   print_report (mm/kasan/report.c:378)
   kasan_report (mm/kasan/report.c:595)
   virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
   tun_get_user (drivers/net/tun_vnet.h:203 drivers/net/tun.c:1972)
   tun_chr_write_iter (drivers/net/tun.c:2143)
   vfs_write (fs/read_write.c:667)
   ksys_write (fs/read_write.c:719)
   do_syscall_64 (arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  The buggy address is located 7872 bytes to the right of
   allocated 8192-byte region [ffff8880218a0000, ffff8880218a2000)

Cc: stable@vger.kernel.org
Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO tunneling.")
Reported-by: co+f9eeccae9ffdde11@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 include/linux/virtio_net.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index fc9667176f23..3135dae031a4 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 	inner_l3min = virtio_l3min(inner_isv6);
 	outer_l3min = ETH_HLEN + virtio_l3min(outer_isv6);
 
-	inner_th = __virtio16_to_cpu(little_endian, hdr->csum_start);
+	inner_th = __virtio16_to_cpu(true, hdr->csum_start);
 	inner_nh = le16_to_cpu(vhdr->inner_nh_offset);
 	outer_th = le16_to_cpu(vhdr->outer_th_offset);
 	if (outer_th < outer_l3min ||
-- 
2.43.0

