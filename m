Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706622;
	b=zlyxpMLP+QDCIOLshAt81p0SH2IyNtvB6yLueChNgCEP9Qx5NHLUaNdIJPbf3icQ45Il
	 YtApO4PzGdj2Z2tqD0qZERNZYzZtqDiJpuzDbTobSj0ryGOubMWnMp4aM3AiUF79lB6Ol
	 cYR0+U7HB5ayZTiqEcB2oRwB9LicogDIPRfdZM7s0bmU9SzH1qvYSgyMjS3n/q5+W0bhm
	 m7gK4iPK9OZRzqXk2OAU+L64QiNezh2P4IK0FnkIABe044eAGCIRUSBM+JUxqLf4iPBaj
	 re4ZxrEGAYurJUcvRPX3zmjvOZw9vrZ2YN2+ykBXwxuwtEuiHSYi3QjkSfgxn712fSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z0kWkpAp1uWtsKwDkTmfAaBysJefe3QP5elBWSNuAno=;
	b=t2hlulP7vewifNBlwEyNyIRW2rfTNilzyHjqI40lE/nBh8FK0vWfKjAtUyTJeo9B4XhM
	 4bHMg2azDYhaqCyE4wkzKZgwvM4/PohgZSutRLwgDID+aguha9urU8p76nE/iYMqNjIoO
	 oV2qwBSd/NmrjsO6F8s1N6kX8PEuUwUlIZKxmN1XGL1/U3pNT0wVB0dIW2/EFczLjxm/N
	 Hhz5vGECNg7J7kba2cJg8vGDWJGFKx9wvChl9EigU2el7kckCKm36UCpIdtqxMk9dB+Vy
	 7qYvXWOy3BcwcLNz9069Vn3zNUpNXWs14ZsxLvpCBy6Y4JKHVyw9dU5emGUJUqmllsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdNBX67g;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7EE606A333
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 05:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B7EE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdNBX67g
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso1749559b3a.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 21:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796706621; x=1797311421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z0kWkpAp1uWtsKwDkTmfAaBysJefe3QP5elBWSNuAno=;
        b=FdNBX67gxWKoMYbXmbTd+IsVKASk6lPKt0O30yzJo+Xhedx4UWgvtkup08oNHSryj6
         UlrhbinGCzjfZ5j7WFOTJB/AA/7pEJrge1487QyuEBMpGALw8DRJtFuJuCLwyqtDl5o4
         WF9lWcgE1ZqPRiHf2RTNHRBOPJGhne8eAgiuKMm+lY7EpzSTQVTbGSrKfV28WxJ7ZZgK
         aZzuH7YGyyM4zmpFxXIDNYaOTSr6uobMFDyveT9WzUsr+lwngK6rr2BTqPVvVqzE8DKo
         EE3UpRRMZ70mwd4bCgAWX1V325kSjnRxsciwCphS+KfCYkUUep+B0twU5dFAqYjGgG3z
         6kNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706621; x=1797311421;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0kWkpAp1uWtsKwDkTmfAaBysJefe3QP5elBWSNuAno=;
        b=XuNXEQ2PncUcB9jo21LlgX/qXURA1/ZQqTnNNanoyiQRGEBNtskCPghzbWWy/Yp94Y
         tfTRP2cfMm8slxWfJVBb4IE+nzCK2mYJR2a3v7reJQ94V9crehvyNdV+oWU6hZWxhN4R
         RhW7/u+OEOEeHp1UKBLPF6ocFuuJ/I4aDM43XLkmYC8dkd+aNTaZ9Xxf5jKRHyLntSr5
         9iphWdJZxEUrMz6xeTAOxGJ/pznHqHfhepJyFvSs2Ljf9ShVTyoGweU+R0x6A+F/pAh7
         /MQolTe/d4m4PoQ7DZPMvzJ9Sm9EtH5chYWv/ZFKiUVvSeP01An0wSTf+DWDVCY0YAMA
         bUdQ==
X-Forwarded-Encrypted: i=1; AL+hErGFANd3uibAQM38vX8VQTNX6EJ7sA7LIkaKRg2C6SyH3b/fJU4UBfKQ/52Tra1oMVFbdplhP18=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jR26OyHvsy/msT2hcNfE0jvG6mdp06wZSu9+rd3TGT1U+v0iH
	CHcSg8EX0F3dFpz0vdH/DAkURyzP6+kIjBBrKsYPAnZtOJ7qI/MHVd0=
X-Gm-Gg: AZFdTZcO0kzgm1TKkEIlRbXmMlDDDjWSjDU2VIidRYIKTyMWtPPkQ6JblREvmh/StCi
	jfkZoo+ohtPgdmC4NytKXZ+jdQAaoW+KOwinXUSMPexVgQdH2grgJuyRuRPzvOxK9PenXFm2fke
	7OFaAFDjuabIf8Tx2BgIPDZquil2LcjCJrKdaIM1ByDayimJXSAlQdD/5krwQO16HriaRWrHEDe
	LCt6ynKZn0HJk0P43SW7oxRLBdkuTpTudV3R0FHK9PNNN9XPKwpiaEBO0vfGmTipkIJrQv6xr8R
	rgU7b5/w2nVS5ci/JTtIF6uOQkfPknVPH8k09TgD86Or+4rQuMQWKCAlTV6bw3zvh5XxpmckH2M
	OteYa2EXwtQXKEPyqdqObNJzZs1fP1aXPvtbUZxzhSeR614buTbLrA7rHqWc5jZg1W3OG+yddoH
	zNq0wCsK5Fm5IZIJxCiCJ5LZRF8ji/F5pSCaDHtizVyK5DadYD7pGSLHvIsx3/NAgbyt7H0e1dV
	uR02mI9AdgefmVPljQ+GUvAxj88/zMnn/W/Lk2vNtgj6iIYpn4F9Kg9MRElGpbk+O8fgpUZIAJ3
	SMi+Kp7OYpIyjNcQkFImFl21Vk8MNSDG44O9qmgehT7ykbzRKerHYvYvb15WK1NdG1T6pA==
X-Received: by 2002:aa7:8895:0:b0:8dc:6d4f:3cea with SMTP id d2e1a72fcca58-8de2e4d5df5mr9984306b3a.44.1796706621400;
        Mon, 07 Dec 2026 21:10:21 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e298b5518esm2330559b3a.5.2026.12.07.21.10.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 21:10:20 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Xuanzhe Yu <xuanzheyu6@gmail.com>,
	Yige Jiang <yigejiang86@gmail.com>
Subject: [PATCH net] tun: release BPF program reference when attaching it fails
Date: Tue,  8 Dec 2026 13:10:13 +0800
Message-ID: <20261208051013.17645-1-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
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

tun_set_ebpf() takes a reference on the BPF program with
bpf_prog_get_type() and passes it to __tun_set_ebpf(). If allocating the
struct tun_prog wrapper fails there, __tun_set_ebpf() returns -ENOMEM
without taking ownership of the program, and tun_set_ebpf() returns the
error without dropping the reference. The program is then never freed,
even after its file descriptor is closed and the device is destroyed.

Drop the reference in tun_set_ebpf() when __tun_set_ebpf() fails.

This was found by an LLM-assisted static analysis tool under
development. It was confirmed under QEMU (arm64) with failslab error
injection and no other kernel change:

  echo N > /sys/kernel/debug/failslab/ignore-gfp-wait
  load a BPF_PROG_TYPE_SOCKET_FILTER program, open a tap device
  echo 1 > /proc/thread-self/fail-nth
  ioctl(tap_fd, TUNSETSTEERINGEBPF, &prog_fd)  -> -ENOMEM
  close(prog_fd); close(tap_fd)
  the program is still listed by BPF_PROG_GET_NEXT_ID

With this patch the program is freed. The fix was tested against that
reproducer and the tun selftests (tools/testing/selftests/net/tun.c),
which pass with and without it.

Fixes: 96f84061620c ("tun: add eBPF based queue selection method")
Reported-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
Link: https://lore.kernel.org/all/2026120712-erratic-refresh-3357@gregkh/
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Notes:
    This follows up on the report discussed at the Link above, where Greg
    asked for the fix to be sent as a normal public patch.
    
    How this was made: the bug was found by an LLM-assisted static analysis
    tool under development; the patch and changelog were drafted with an AI
    coding assistant, and I have reviewed and tested them.
    
    Testing (arm64, QEMU virt, v7.4-rc6 292ac9b693fa, failslab on the
    struct tun_prog allocation, 8 TUNSETSTEERINGEBPF + 8 TUNSETFILTEREBPF
    attempts):
      without this patch: 16 of 16 failed attaches leaked a reference
      with this patch: 0 of 16
      control runs (attach/detach without error injection, and the
      previously attached program) free their programs on both kernels
      tun selftests (net/tun.c): 103/103 passed (91 pass, 12 expected
      failures) on both kernels

 drivers/net/tun.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index ae05b1e58aba..e08502727dc2 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3208,7 +3208,7 @@ static int tun_set_ebpf(struct tun_struct *tun, struct tun_prog __rcu **prog_p,
 			void __user *data)
 {
 	struct bpf_prog *prog;
-	int fd;
+	int fd, ret;
 
 	if (copy_from_user(&fd, data, sizeof(fd)))
 		return -EFAULT;
@@ -3221,7 +3221,11 @@ static int tun_set_ebpf(struct tun_struct *tun, struct tun_prog __rcu **prog_p,
 			return PTR_ERR(prog);
 	}
 
-	return __tun_set_ebpf(tun, prog_p, prog);
+	ret = __tun_set_ebpf(tun, prog_p, prog);
+	if (ret && prog)
+		bpf_prog_put(prog);
+
+	return ret;
 }
 
 /* Return correct value for tun->dev->addr_len based on tun->dev->type. */

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.50.1 (Apple Git-155)

