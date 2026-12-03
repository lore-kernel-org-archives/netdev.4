Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282126;
	b=S/sFogafskh4/VGyuGL2/6rurbNjkkIaLPhbNN7drkdCUYqOf5tyUlb90wDqBT2re4BP
	 ja26sSzfgsQ+/HYHz/YaByLHQHlbChZOY0WVpp5C7NhhXIM7A+a7E5z62nN7IxYHeKg60
	 FwuJRWDMSllrAdJoeTE859i30HCxS037JM1HVNnRa/zPVgmiSpDJuCxChy9tEkGUfZKwK
	 pfBcL08kctjRji6IYoNNgnNi/9+GPwrcTJoPzkc/PkC3sxzGryLBqXq7K5S2LLpfEvPYi
	 f/jJHDMjUMPMCVK3DTgrFP9zrz1hjI04mRYHJYsqsNXR0/uQ70TKbvu2uBseMoZZd/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
	b=gcLMmum+AW0SQlw8muJvF/bb0FMAwR9reDMFnYvkV8oH1OdyBfU1lWNptLykilPsE1wH
	 yspPqo0nwXoTzBABlUKx9VLYyGeuXTkhv4j1N95FQ3uaSQ7tVteeqFQmE5qr8GMX88O5k
	 FVp1s9xxmmDZA4062bJET7gdljNpKmkNdiiqbXqPam9pDwvDjH79iqVwf0iYr7d8bW3qB
	 F9ycBRgxLTJLVNzy0vTNZzxJ2KchbhQOqzFRQbNSWB/Oh24oSR+m1vwgVYGQVZneUf2db
	 pVYzDcE5uSWPGZFOmlvpbyTzHgJfEjaz/Nr76Y4FVBDXl8hOisFUXz0YMOOFatnj7Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kD7OH5gu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABC6606A339
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 07:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ABC6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kD7OH5gu
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so2429031fa.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 23:15:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282124; cv=none;
        d=google.com; s=arc-20260327;
        b=p8oHl3xk6aINBqsNwdohPUXLvvSLZDum9Pt3u3zjuiQWX1pRie8znt0XVZYxxK42U5
         +jCO4fSSAWpdlmCyawJELNSdn594fSGHNXumNhiIEihqG/8vXAfJIXgb+Dmpa7WGxrR1
         WhNOn5X47q/lzbLlPvZ4Qi3UWhiwU7hM8sS1w7tvoF98UDoebdgK5Amqij3T4nU+oeyV
         /RR2AxvFdPD0cor71Yc8NqGhRuAc8HAb8gIfBC0XuEY7Ehi2sqhlE+Nu6ZTaXLaqZD1y
         aOaqbKbdsQcFk0QUALkdSwH644bKsdph7XvkoB53KHH8FIgVgkVIAvDa26rtqyMBIbAZ
         69Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
        fh=xe7/5yqqXpF+cbfa80ryPxy7e/lVW1ppCbk9DOe45/Q=;
        b=U31uu55Ni6v/Lqc5fv5E3Ze3V2+6xrPNKtPZBul2lufhZ2DSx8SQ1fcKbFEFhsR/oJ
         ZVJvcBbSHQ9XaUH5vdGVZKN2X4/d4T1l1YQ8xOwqXEUyjXqAN5JQCv+f7Jn//gzJCC9N
         Cr2KYTp+8JwViqgLZJgl7Lrx0RNwyzbzaKJKDhx6K/ZSWSfZzbPf3i/R4gbVC74U+WoJ
         XFOiO9WZX7AmdnKD5LNutI0qVZXkkQ1RptZwyLGb8msku0nqTCR+13fHWS8JIcB1RXAv
         H8X5uEjMOGL4ocned8iN03eDrrUKZyEG9U4lmPp02pRrMqpwMi3J0q4ApsdO60tV2Q0i
         O+oQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282124; x=1796886924; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
        b=kD7OH5gu90JvBQ0rE6QnAbsIafesVe5gwzI5/IyRbwtArLjQfnSBrP/HCLCcCXrHkc
         hYsqSaoSlxIqMS+Ex4ei7EcXoLXvIT9yjYfHt3GhkY4EVlrAwsjBI0qQb8nvgDUneDfc
         sK/1+iUnBbWtV7wgeHa6uesJnxRM1a6wNrsCMOmzRTNiVOp0SJbjy51DfsQukthBX2VW
         EkylIZ0WW2340CbynCAHOGoVAVBGRcyxcB0IVjo9fZ2bg5UuU+Kw+QgziUip0zPCXJ2p
         vsKV/3vl8gCTMifIvwaMSg5RXZ9uxa6lYarnkVA2exIHQP0iMBLhyn1QRiLxfkUxE2Cn
         KaiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282124; x=1796886924;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
        b=A7HCfFdi75FaGrS46GX0R5DBQA8ACHqgk44DMUxys+URBg9Np7l2zaRyZ/4ydePBxE
         ox2nuvItkv91qAhxERUCKOF1AgVfHNizuC50DbnCkyaZ2m8t9WzrfGm0h6mV2UPicQ+c
         eQ5wt8Pt1vhNRz4rzAZSk3Cw2BBXwSdjA5GIr/1JvqDaU62gS5z8HehhTafLgxV2DtLm
         tz6NHDYWmhdG4Fb1qUVbtlThspHXCFhk2TM4LgtCuc8hUrO7rKumvAmxyq1ZAq/kTH+R
         DSvP4s1roklLfWk+xNIlgSr6UCRyN/ZN9YhEyhxcfrz4xCf+VUZTmmhaLY9PmWMpIgMa
         A3tA==
X-Forwarded-Encrypted: i=1; AL+hErELs0tfPoeLevAnN8kbHmkLUY8jDkwJSEyzTffaihL17U6jjijWcVxt7odrB/uDalLqUrHKrV8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ohJQkcm6YU5G8KYqCbjTvX3x7Se2+BbDHv493P6BbTb6szW2S
	M+9mtVKDhcUvvMFKuKzbZnLK7AFVM4v/kOiRNAp4Qtko89mjDiK7bHN7AK2gjIR/akSh1Q4/lH6
	drHHop6aJMIGleKTRpAJZcTq0HA7ZsaI=
X-Gm-Gg: AZFdTZejBsPFyo4YoOAwj4A+xjOXxd3EXP2C2qPyqn8rGxaHc7CD/58EfiR6NJ+7Tfd
	gNfrXbEp1Og94ePjDqpSfZ+OMql92Qfy9rBvrMbb1p4mC+7na1bCQvVSjztDLmpqNuXae0yL3Za
	u/Ca2J6RdeBy66WAacJMU00nqM1jlGlxi1xlqi/8hamcPYfYrW3NbQMgqBh5lRn21orkLN5B3PB
	yPd3sWMDvsBrS1Ddie0DoaUapk9yUZ+D3y7zof1E/S00MQEuspSIokQbaR0CQ6fLvPi9ByPgyDi
	MvwowPXUHld4ilUT6NmWnieGLotZPl5UgVjZULvIvkbLfO0ZXuu4irEgxS6KWJoCZ5CvJr/bOWu
	1ZBlKrVsc0/HpbNnXUXQn6/f3OsWrGD62npZdlFD5CiJgRpcobnPMCWtFjxu0HV234xZu8eOwPo
	OibC2zq2qnE3W5Fix/F5O5TFjEnnVav51wig3C2dZPbpkPKXZT9aU9xUR/khIjQks/8IqAv5hIo
	sDSxx3KKj9Ep+a7ARCT/x0=
X-Received: by 2002:a2e:be87:0:b0:3ae:bb4:ce36 with SMTP id
 38308e7fff4ca-3ae7fa43839mr126468151fa.24.1796282123777; Wed, 02 Dec 2026
 23:15:23 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 23:15:23 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 23:15:23 -0800
X-Gm-Features: Aa3M54paqU6MmpoQOucMvwPDW665TYmDHjxcRZJB4EE09M1mCriANnshvlDI-p0
Message-ID: <CALa7h7EC9DV_3Y_gbQFZPKp4twti4=jPsvYFPfwwsMBPS0KXOQ@mail.gmail.com>
Subject: [PATCH net] nfc: nfcsim: stop link and works before unregistering
 digital device
To: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org
Cc: krzk@kernel.org, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

Commit 5e7b30d24a5b ("nfc: nfcsim: fix use after free during module
unload") partially addressed a use-after-free in
digital_send_cmd_complete() by returning early in nfcsim_recv_wq() when
!dev->up, but it did not close the race completely: nfcsim_device_free()
still calls nfc_digital_unregister_device() before setting
dev->up = false, shutting down link_in, and stopping recv_work.

While nfc_digital_unregister_device() drains and frees every pending
struct digital_cmd from ddev->cmd_queue, dev->up is still true and
nfcsim_recv_wq() can wake up on an incoming frame from the peer device
(or timeout) and invoke dev->cb() -> digital_send_cmd_complete() on the
freed struct digital_cmd:

  BUG: KASAN: slab-use-after-free in digital_send_cmd_complete+0x76/0xa0
  Write of size 8 at addr ffff888007d9bb20 by task kworker/3:4/66
  Workqueue: events nfcsim_recv_wq [nfcsim]
  Call Trace:
   digital_send_cmd_complete+0x76/0xa0
   nfcsim_recv_wq+0x30a/0x6c0 [nfcsim]
  Freed by task 64:
   kfree+0x308/0x530
   nfc_digital_unregister_device+0x1e9/0x2e0
   nfcsim_device_free+0x2d/0x1c0 [nfcsim]

Mark dev->up = false, shut down dev->link_in, and permanently stop
send_work and recv_work with disable_delayed_work_sync() and
disable_work_sync() before calling nfc_digital_unregister_device().

Triggered in QEMU KVM testing without kernel delay injection while
unloading nfcsim during active LLCP traffic, and verified fixed across
200 nfcsim load/unload cycles with KASAN, LOCKDEP, and DEBUG_OBJECTS
enabled.

Fixes: 5e7b30d24a5b ("nfc: nfcsim: fix use after free during module unload")
Fixes: 204bddcb508f ("NFC: nfcsim: Make use of the Digital layer")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
 drivers/nfc/nfcsim.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/nfc/nfcsim.c b/drivers/nfc/nfcsim.c
index f8e5c4d..f3ddae6 100644
--- a/drivers/nfc/nfcsim.c
+++ b/drivers/nfc/nfcsim.c
@@ -411,14 +411,14 @@ static struct nfcsim *nfcsim_device_new(struct
nfcsim_link *link_in,

 static void nfcsim_device_free(struct nfcsim *dev)
 {
-	nfc_digital_unregister_device(dev->nfc_digital_dev);
-
 	dev->up = false;

 	nfcsim_link_shutdown(dev->link_in);

-	cancel_delayed_work_sync(&dev->send_work);
-	cancel_work_sync(&dev->recv_work);
+	disable_delayed_work_sync(&dev->send_work);
+	disable_work_sync(&dev->recv_work);
+
+	nfc_digital_unregister_device(dev->nfc_digital_dev);

 	nfc_digital_free_device(dev->nfc_digital_dev);

-- 
2.43.0
