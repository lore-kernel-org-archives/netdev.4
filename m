Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795872908;
	b=f0yRkjGSC0w0680sIXwWB4qfvtjkJ/34KcgLW5qb2Okf6pWkipjIzSKpp5D8i5siNSZ6
	 rT2tMaXb2fnoEE+y8cGM/VFfm7eCjA+j1skCO1JaiPqkf12KpWpDyhMu2Ed0k6VQuwYo5
	 6tdAhHztJB/R3NqqeZTqCZnc+TCew0sSAgDbyQFIm1DqUNiz6DwY/VZfI9nIyQQJ5ATaN
	 qqdnL1z98Z8mAgPobAghIseQbTzEhfu41AtS/Tzd2BPcNPCX7J1HT+dsXSN8fsLd9M0qe
	 //Zf6jvpr7BNwHYLLcqGOiA71wZByxse5rl4abhFu2SSzpZJITbfvpqFDzqyFpM2P5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795872908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1nx0IzBlV3p41W0idmpXgDKraGpG2B/QDdKxYpSRZy4=;
	b=QrJ7Awa9IcdvRLZlKxALKjv9THdVzgTfV0157OB1IeWsHo2be6JmJFAv/M4cazdWjUAd
	 ax2HHcILV/UOuXQJmbSBvknsZXKEWrqL2pi6yJv5Nv8D7tJOhoCKyjgbyLJHBLbhdymZ/
	 0fWxWkZRkfT2CTIxLTO4VxCUWvD2RaQNT1PYcsO3uQEMej8aiQBi36N5naWqBP5R4K1Xl
	 bkusGKaIzfbvgSMcYo7JADxVlrpTKumg5/Oe8NRJTaXP5FXE4ztNJtw7HTiXsGvvniUIY
	 PLqzRlSj+FtC1xhvfcRV1s4cU5LKDKypV2SLmDgZpT5vjt8ZFBIFFVXFQNEVfon1TQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=T3F6MRzw;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5624606A325
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 13:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5624606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=T3F6MRzw
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c51a02ad3acso649497066b.1
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 05:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795872906; x=1796477706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1nx0IzBlV3p41W0idmpXgDKraGpG2B/QDdKxYpSRZy4=;
        b=T3F6MRzw105BZkXfBg8hzLvHSKprefjiEj6JEoZCWndh/uwYgDjXRMZptAwkUs8m2q
         HewT6Kq/PWn6gzLZQ6F1vG2iI9Yu8tBTYSCzGdvwUPhXeydOfaSaZnHgfqhyLcoVXvzq
         JB6/cN2D0uBVfdtPqZGTdjRU8XEoiN91QuR7/bRpXLNBlP+XxUvPgjiNshdkFqcMkGMk
         /SC9HA1Veywd8csGIMRPjGL+KiaJEsrWSQpYckSLGoDI7X+8CaRTltQkbk2u9iVoGQGN
         d8N2JuIrqCM9Qg1cRtBNNgVrewB58pCnCOKEyqnGxc2Zb2AWuYycffRqtJVOyGIzRgyI
         a0pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795872906; x=1796477706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1nx0IzBlV3p41W0idmpXgDKraGpG2B/QDdKxYpSRZy4=;
        b=h28PvUCE0f8VhGrtFyo8qYUqfbkiyqKFrBx8UKY0dYAafJsiFX0DHt7cBPVsGL9Cr+
         jVHKmmFxNlZF+vQ0JLkadVGad7+lJJoLfDo7/Qy0FLDxpLP+w2pJm06GQfe58W4swIHu
         tgZJERECoUNdROlLQVUbrdfnRqtO3TvDOXeZhbyT1gQAf4vdacKmfUXSsJjQHSNSySJc
         8i500b2FDzLbg3jvFKPKhKzyrm/87Ry9MUnPtccJ8aKeaeCfOxVMgyEXM102toJBPrYk
         AyKKjPAd5bmuvYFyms85wHwUSC8tw6eahwN51LV+sYfyUvH5inaUlGL9i31K7MrRee7H
         xRCw==
X-Gm-Message-State: APuU4Z+KG0z04JYKtrqCb8QrqepJtuXyde8YLYGrxVxOFFvCn/lbufTl
	VBw8BmRk8PDVykGfwPSGeAem2WivRpWXgIjIUgcvd1KS/4d6EH0i9icqWAVDdN4ySw==
X-Gm-Gg: AZFdTZc4ej5MmnNN63tuXrT4fC1XK8r43wE9lADCtTzkTToptkbUYZM3kyEeWvRZXAq
	n6mKldnaK3OH931llxO3d0uUgBHSxvLiY/jXa7KymUks3TQqVWVT5aWakpnc+GXf7/YgHr2WJTc
	UsPQA/sbItZ1SL2sGrxB3VtXiNhSzaqgOYR/VG1+Nx0p27JNToBZvw7dX08+oc96yINoy9wP1fw
	GFPoHzgOB49nHaVxnoGhLidIWDIkG/Mi6V4cIZqk39K/04aguO7gJvE6UvmXLCCWRB3mfRtBU7C
	xCoU/lXopNc8ZeZibY86nCzX70JnxUZVWsgG11WxMwRviW2j1fb/HQSNlxVTCPQMIIFpyzTQsUT
	NVBXrsNoXooA+8qWdjSAYwbn7iFDNC5CA/33ASkPMnUSn6D5jgewREcajh/3NQ8Q+g/YSVCOtir
	hcYPxXZNwEnl3rclAh+GkjO2QlrmMFjkEhZbcLiJr/w0wAaBSxjh4VPizcbA/OBPJorKF7nVB4R
	rqsC4Hae+KevO1ToI11kYEylWQGcxasb/yRHFnbrXe9marss16MuczzjTRlCKrC1EtkGCkdbZkA
	wmcEER9TLh4tvqibN4tlv5O4BGgEhklBdmvWRJ+u/rq14v5pkeJw1lZs3bQJMjOpLhogZgp2jW7
	gLJbKETDwO4rajgZycdMQPVtwCeL1ZOb6uZz9TU6s1Qw0x843mOuGG+dSh7FBoHNjnONimlMd4X
	f3+xeJ7kuV199t6XjpnQ+GaW3JTjx+/2gbW/jDphAqd+UXthtdcUgdC7OsoyJtpvy/O4a4uCask
	gEZNqPndvt+N8AwmvcH2jOOUQLX61+LfXdOGaX/9IDCaK66MKSZYS+eGna6M8y8oPjD+p3df6Gd
	H7hizoZD8TCjPEhc+wgnDiel++mk8w0oIN31ZxtY7G+6MPsUkHWQCw==
X-Received: by 2002:aa7:d353:0:b0:6ba:22f7:189e with SMTP id 4fb4d7f45d1cf-6ba37d63cdbmr13811986a12.7.1795872905760;
        Sat, 28 Nov 2026 05:35:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p200300f247080f000000000000000a27.dip0.t-ipconnect.de. [2003:f2:4708:f00::a27])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1d49d992sm5282111a12.26.2026.11.28.05.35.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 05:35:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>
Cc: netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Linus Walleij <linusw@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>
Subject: [PATCH net v2 2/3] net: dsa: hold the device a queued FDB event is reported to
Date: Sat, 28 Nov 2026 14:35:02 +0100
Message-ID: <20261128133503.3887987-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128133503.3887987-1-julius@bairaktaris.de>
References: <20261128133503.3887987-1-julius@bairaktaris.de>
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

dsa_user_fdb_event() queues an FDB event on the DSA workqueue together
with the device the event was emitted for (orig_dev), and
dsa_user_switchdev_event_work() reports an added entry to that device
with SWITCHDEV_FDB_OFFLOADED once the switch is programmed. No
reference is held on orig_dev. It is a DSA user port only when the
entry is on one: for an entry on another port of the bridge, which DSA
installs as a host address, it is that port. DSA flushes its workqueue
before one of its own ports leaves the bridge, but nothing waits for
the queue when a foreign bridge port is unregistered, and a work that
runs after the device was freed reads it in br_switchdev_event():

  BUG: KASAN: slab-use-after-free in br_switchdev_event+0x41b/0x550
  Read of size 8 at addr ffff888004d00000 by task kworker/u16:0/13
  Workqueue: dsa_ordered dsa_user_switchdev_event_work
  Call Trace:
   br_switchdev_event+0x41b/0x550
   notifier_call_chain+0x9a/0x2a0
   atomic_notifier_call_chain+0x5a/0x110
   dsa_user_switchdev_event_work+0x32c/0x4c0
   process_one_work+0x8e1/0x1640
  Freed by task 139:
   kfree+0x1b7/0x550
   device_release+0xca/0x250

Hold a reference on orig_dev while the event is queued, as mlxsw,
prestera, sparx5 and cpsw do for the device of their deferred FDB
events. Unregistering the device then waits for the work, which does
not take RTNL.

DSA held the device until commit 425d19cedef8 ("net: dsa: stop calling
dev_hold in dsa_slave_fdb_event"), when the report still went to the
DSA user port.

Found by an LLM review (Claude) of a DSA FDB change of mine. In QEMU
with KASAN, with dsa_loop given FDB operations, assisted learning on
the CPU port and a 500 ms delay in its FDB add (test-only changes),
deleting a veth bridge port right after an address was learned on it
gives the report above in 3 of 3 boots, and nothing with this change
in 3 of 3 boots.

Fixes: 93c798230af5 ("net: dsa: call SWITCHDEV_FDB_OFFLOADED for the orig_dev")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2:
- Rebased on patch 1, which changes the same exit of
  dsa_user_switchdev_event_work(): its out: label is above the
  netdev_put() added here, so an event it drops still releases the
  device. NIPA could not apply v1 after patch 1.
- The message says how the bug was found.
v1: https://lore.kernel.org/all/20261122173347.791590-1-julius@bairaktaris.de/

 net/dsa/user.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/dsa/user.c b/net/dsa/user.c
index 81f0d3901209..2073129b9f87 100644
--- a/net/dsa/user.c
+++ b/net/dsa/user.c
@@ -35,6 +35,7 @@
 struct dsa_switchdev_event_work {
 	struct net_device *dev;
 	struct net_device *orig_dev;
+	netdevice_tracker orig_dev_tracker;
 	struct work_struct work;
 	unsigned long event;
 	/* Specific for SWITCHDEV_FDB_ADD_TO_DEVICE and
@@ -3697,6 +3698,7 @@ static void dsa_user_switchdev_event_work(struct work_struct *work)
 	}
 
 out:
+	netdev_put(switchdev_work->orig_dev, &switchdev_work->orig_dev_tracker);
 	kfree(switchdev_work);
 }
 
@@ -3775,6 +3777,10 @@ static int dsa_user_fdb_event(struct net_device *dev,
 	switchdev_work->event = event;
 	switchdev_work->dev = dev;
 	switchdev_work->orig_dev = orig_dev;
+	/* The work reports to orig_dev, which can be a foreign bridge port
+	 * that is unregistered before the work runs
+	 */
+	netdev_hold(orig_dev, &switchdev_work->orig_dev_tracker, GFP_ATOMIC);
 
 	ether_addr_copy(switchdev_work->addr, fdb_info->addr);
 	switchdev_work->vid = fdb_info->vid;
-- 
2.53.0

