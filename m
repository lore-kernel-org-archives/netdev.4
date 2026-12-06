Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549085;
	b=CcAZs5otaqhehvbpSglju8/AMGboK+zE6veBPcg9mtHqlfeoKKY2BuFSnPUeVl5T9eua
	 yP85v5fQJ2iLK/xpNRbAi0lLigz1wxjg/PtlPezCaRpr4wzeHWfnX/DRfWy5IDm6Re0bx
	 2rzsHKUh2cxFeRlqgwVgOMGgddbvyz8jbeej3ZHYnaxlJ9YZ/OGg2vjtfZJsOHefqHvWB
	 7g8T8Cq35ylF0siYs2SS82OoMjOMh8dN3Eq0nOz8ZkJDbH8RmdGoQksz4Q8QqJ4W6MeER
	 98u0q5+60bZJzBT4F0fiifMXN+PLoIY+PR6zcliwCwYUMWYJDngtp9KIQ+ZK08N0avA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EKZgbaEHPBvmUyXpSyH6gmu7A1GIq3iymTAU3arlN0c=;
	b=rRukw0fOOE0xhD0f1rFDhCKF6B59QqhJsp3ANVLdsmt9xbQUum1aQ1nrF0U2bo25OJ9G
	 dg8Z7Xk9pRBRROEf5WeLtIbLZ2nvgYT5lezVmQmVs9MnVEeMnUV0Tzd2uwQJ54Hjqmsm0
	 eH9ddJRJAqyeF+ryVs8vPyhekNEDfujorgldaRzmA+w7E34bxQRcC/qrD/91h6JDnEd9m
	 Ud1u7J2yIQyqVVTcbfu+vaSxsnEGagKbzrvn6p8kL4xUBbjvRnj6NZLMdDD7+I1vJOc2r
	 uimoF8n7CgauNtJbUueCJtSoz21xA0+X79nVffGSWy23MeI5QjtiEtleZtqB8xmOtpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cF5n+kMN;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5353606A685
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 09:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5353606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cF5n+kMN
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5551b16381so21834566b.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 01:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796549082; x=1797153882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EKZgbaEHPBvmUyXpSyH6gmu7A1GIq3iymTAU3arlN0c=;
        b=cF5n+kMNBM7u+o4TBOncaEaTQOCFL+v4/PBEDMrxcgoykmadMdrZgrgccFPcaY7ojP
         waILjbs9c0f9rcmSmekg+iET7/PJMEvvn0NBZajL1xGnrH9MnzrZ13TJAGeL6Vh5RyOl
         foV4aZ/e50UsVl+Anj+g/evOo1323gX4223BpGG/W9V/wOqpTJxmwgW1/EkKw29P/PiR
         9KsQqSShb9/G/ZeiY6bJij8fpbtt5NkLRdBnCHeZQ14c67jDfA7zicWXAZ0CtkweseMS
         h5JAJ6FrhWqepoeBljV4txXscxix7V+vDrj48BKjN57MaD6T3kj9eGJZn9mNXNSA/lpc
         clrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549082; x=1797153882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EKZgbaEHPBvmUyXpSyH6gmu7A1GIq3iymTAU3arlN0c=;
        b=DOg8gOUmfpowSFjD0F6U9IkUuQob5mPPsOVk7Fp9gErdGB6TSGYS9QNKypEaVdbGAU
         FEiH83BFZkw9Cmpcnz5LhkFCaeG0FbxRaMLKgMIvQcYg5vganO+PFIJz3I0PRe1tA0qe
         o+Uj+0lzYwbC1vWQzrkE5pdpQiYo+zlpf45wL7smbQrXpNp8E2U5pUhnv3Xcwp82Pg97
         l3bFqmeBF7i7YbeJCAKF70lIWIbELxrNuhYaW5wRJGNQbdW+sCWDnESRPBQyL3CyHkqh
         DcIZz6i3nIM+LSuI/wTnHPAXhifw6Ps1HK9Du21mZA9uNmz9aIbsxkWhqKn9zGexp3Yo
         w37w==
X-Gm-Message-State: APuU4Z8Gq72Bo1eMFzRdEwQCtIci78XyXGqV2xwhjJ420nCkwSa1YE3/
	yfACns5EixNifvFyL8Gt76WbkuMd2pyhorfYxgfaab5GHzVpBEJaahaR5+b1tJZRig==
X-Gm-Gg: AZFdTZdcnhApM4NzCmrrkyC2zw95l525Y2EqDfpQ3CC15lzUE3rn7GTToFLb93GrXGG
	PhEi2A9s8/p4gtN0A6r/MzWgtut7LQh/5CEWQIH6WGnMYqRS7mj8vJJyVwjPXlTN1wlSUfZ8C8b
	LSfSO8pzXnJ42NAPQiqk3KLyBt0Ydql6pdYhUK6yjKXFPTycFFRcMjeg/ARmLSXLBHXK0vj0t/Q
	tY0SvxIZa+IYLM/xS6Zz9UlvZA7XgiGKh0AAQvqerXTJg97lSDfxtvlAFpnYKhzqlJm8XEKp677
	isbRHVM5U4PdQggCV94ldut9+YjyiIr8acvb4alfYvk/0RFh7MjmVjukF4aXSwbh2G18Aoet0qJ
	PtaQLkDZlfjWTFrCeTiewp/OWCBlu1TEpq7nCvflmWhBPYFcwb8nsw27h84nHNGL8bu7IORMokE
	vnla+BDM1x16saec4sEbNldkqDapsrDIPMedYNTWKdAguQBixB2E3lTcht1nEKB67Y89XYy3YfP
	3dirH8SWOY6cuy0PCpSqUHq17PW/9fD8Tli91Pi8AUKwAA0tZM1/9Eav6qCVEn+x4Duu4K1b9nP
	ltE3GxAAIgvEuHjSmrl4wf7WTkyFvQwYO21tjybGjEAEImKxK8mYJ/hpNn/b/F15kXyo23oY3SU
	v1EX+pM577r2FX0yRhkhktPWKsSw3lXDMRtqTYLicHxesIVb9IXxWW4XlnnBDh+jjp5WmpIp/gc
	QLB6kYYB9K3sVQeljOF9atZminAW8J93vO2npyZvOnYw30s1uscF7LMJRVova4DfFQF0xQW5r/j
	NhQ//BW7+C1wWedsRlKtfVDl2zL+jIBo5XSod4UfH20t9e6mYY+HwQYOFSsHtAkdfrAi3mgO0t5
	GnHlzJwgMWUzw9OIhTw/a6yfmQGzShUlFj9XmGAHrrE=
X-Received: by 2002:a17:907:ea5:b0:c31:7495:e57 with SMTP id a640c23a62f3a-c526252d478mr465483566b.44.1796549082187;
        Sun, 06 Dec 2026 01:24:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5546d69674sm75055666b.26.2026.12.06.01.24.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:24:41 -0800 (PST)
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
Subject: [PATCH net v4 2/3] net: dsa: hold the device a queued FDB event is reported to
Date: Sun,  6 Dec 2026 10:24:37 +0100
Message-ID: <20261206092438.95580-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206092438.95580-1-julius@bairaktaris.de>
References: <20261206092438.95580-1-julius@bairaktaris.de>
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

Hold a reference on orig_dev while an added entry is queued, as mlxsw,
prestera, sparx5 and cpsw do for the device of their deferred FDB
events. Unregistering the device then waits for the work, which does
not take RTNL. A deleted entry is not reported to orig_dev, so its
event neither stores nor holds the device, and unregistering a bridge
port does not wait for the deletions of its own entries.

DSA held the device until commit 425d19cedef8 ("net: dsa: stop calling
dev_hold in dsa_slave_fdb_event"), when the report still went to the
DSA user port.

Fixes: 93c798230af5 ("net: dsa: call SWITCHDEV_FDB_OFFLOADED for the orig_dev")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Found by an LLM review (Claude) of a DSA FDB change of mine. In QEMU
with KASAN, with dsa_loop given FDB operations, assisted learning on
the CPU port and a 500 ms delay in its FDB add (test-only changes),
deleting a veth bridge port right after an address was learned on it
gives the report above in 3 of 3 boots, and nothing with this change
in 3 of 3 boots.

v4:
- Store and hold orig_dev only for an added entry, the only one the
  work reports to it. A held deleted entry made unregistering a foreign
  bridge port wait for every FDB event queued ahead of it (hosted
  Sashiko review of v3, Medium). In QEMU, deleting such a port behind
  five queued 400 ms FDB additions took 4.15 to 4.18 s with v3 and 0.05
  to 0.10 s with v4 (0.04 to 0.18 s on net), in 3 boots each; the
  use-after-free reproduction stays clean.
v3:
- No change; rebased on net e9d78fc6741a.
v2:
- Rebased on patch 1, which changes the same exit of
  dsa_user_switchdev_event_work(): its out: label is above the
  netdev_put() added here, so an event it drops still releases the
  device. NIPA could not apply v1 after patch 1.
- The message says how the bug was found.
v3: https://lore.kernel.org/all/20261204222045.214014-3-julius@bairaktaris.de/
v2: https://lore.kernel.org/all/20261128133503.3887987-3-julius@bairaktaris.de/
v1: https://lore.kernel.org/all/20261122173347.791590-1-julius@bairaktaris.de/

 net/dsa/user.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/net/dsa/user.c b/net/dsa/user.c
index 81f0d3901209f..8b7e56416017c 100644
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
 
@@ -3774,7 +3776,14 @@ static int dsa_user_fdb_event(struct net_device *dev,
 	INIT_WORK(&switchdev_work->work, dsa_user_switchdev_event_work);
 	switchdev_work->event = event;
 	switchdev_work->dev = dev;
-	switchdev_work->orig_dev = orig_dev;
+	/* The work reports an added entry to orig_dev, which can be a foreign
+	 * bridge port that is unregistered before the work runs
+	 */
+	if (event == SWITCHDEV_FDB_ADD_TO_DEVICE) {
+		switchdev_work->orig_dev = orig_dev;
+		netdev_hold(orig_dev, &switchdev_work->orig_dev_tracker,
+			    GFP_ATOMIC);
+	}
 
 	ether_addr_copy(switchdev_work->addr, fdb_info->addr);
 	switchdev_work->vid = fdb_info->vid;
-- 
2.53.0

