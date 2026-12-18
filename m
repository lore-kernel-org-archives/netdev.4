Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585143;
	b=uMMdi8Atwnc/8JCLqpl65uw+Skng4ZjGS43W3sTo9nclOmrwTE+9/h/tWFlgf8NklxUU
	 Nd06vFC43YddPooZ9caizu+oQNItMMcZd+S7xbgSGoOFQyPyMPNogR22Pht/ATYaruoFS
	 k4l4PSzwqVf6zht94HZJVxkYiBQqXjJcmrO7zrCn+CKvLMXz+qi7PCToz0gvAkhjVuoco
	 l/xhHip5UtRSEXEz8ptoAOJKilyoA1141stHZqh1Sqw8cy5pnW4h6+S6ULW07g0XHf+R5
	 TRUJSWgcJUhrNmcshQFQDnHwV/jPlPsAgSazpuIx8iqvFAFH1yl0nr5UfLKxzffTP1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=22y/nuHsGwG/fHempVAZXQVTj5WRVONruCLOmLRktvo=;
	b=sW2VTSll+RKazhz4VTCfnUcThyhoXpSMkYFhESnqnKBDJvWgIf/aatt65MXtn9aY/Gyb
	 9TFzgmvz9FGK/aZKeHBMRGpyLG8KJyPQa+fq5nn8apzlq/UHWlyMs6BSZhYCuROdkX6am
	 69LFdDxPTxWNrC9AscxYtgAlAVbGOFb8RUSPzYcbDJeslg/7/qQSzomA9SIzPjlsY0heJ
	 S+gUoaDCf9cnKEb1gMWmM3o1pCt7aChMn2Sr2jmu4Ucn1AZzY6vwdhA8SFbJuig33bfFM
	 mqo5ij+fdsmNrLTVpB4RH7F0gLQRSrRqcxftq1KVaRBli6ZjZ2CV8pol7TFtxuR3/Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Cei1dRMN;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FB8606A33D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9FB8606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Cei1dRMN
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so1855193a12.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797585141; x=1798189941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=22y/nuHsGwG/fHempVAZXQVTj5WRVONruCLOmLRktvo=;
        b=Cei1dRMNzB3kSc4AwIQUvMEjNWZedNqE0tXfIpLbAENlbULA8FFgmI5QLpTL/UA1Sg
         FDmutaOo/1ldVQNn8Q510lVyofUpHYpsJZHhNYnc2Tt8Zfb9ujwlEQapRgZkJ7kLTged
         Vamt9CZFGHCW2oWOlbC5TNoPyLeCtJ8vXqgyvEcXwq0URGcQtoJpfBDp2ZXh6XDd5BOT
         /TF/8WdSwMCmh4b0MnZGrSRi9UjGHtr9jdoyTyfheZbndUCtv37+LO+xGFjQ8mzALIbV
         v1k4gDeo9xf/O0aBC1IAzq18IkxWhQ8xjPknl2kNbBfY1JyMwDjCx2WASoxB+KFK1nuy
         1INg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585141; x=1798189941;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=22y/nuHsGwG/fHempVAZXQVTj5WRVONruCLOmLRktvo=;
        b=hVZmaE/txF9mAnDQ0kSvQhV4P8LUDuCasAvsyykDqty5CsDOak0/oYwLs6S/nAMxi5
         OoGMQ3CVQyY0S2XS3QGfJQQVXAEIt7IhxsQe+5YNpe9x7IYqF2psKhVOPYTNJl/WpnHR
         kI8aAkQrM0xnPRJvmA3qn9jRio5xGqzyk38VzdS9gNdKAygezT2mRQuAFsnSmYPVR9EE
         oa3XSl6jks7POUsepbMvKBZeHSZgshz2q+67+QO8EQOJY4Iv5ofw0Y3F3dMlZuF/LkIy
         mWkXMmFsmtFt3kWDMoLPAdKfA4NxmYTZW0U/JsCmKiNeB7cTEcAno7o9O9JEnFvapsUv
         +uKQ==
X-Gm-Message-State: AB4q+uHaW7zlSSnrI4Udvt77mtQ1Y3OXY04YOSa4D2OA3s960hI/fLUs
	ravjL8mgBGW2LxQ13gVzguABz4c9Usd6gbAmQF48ymyl9VbvikO55FhPJWpQ0G/Yew==
X-Gm-Gg: AZFdTZfXUi9OWdhbCLiBbXVxKvquBELnDHWuQ0DFPm09iHe6aDpNCciE2foMxxBUcd3
	xbUrgWoSzKGmL1X3tYi9jZAztirvRt5Qbsh5JUPO3G9+q2FNMAVlsh57ac6EPwBZ6dRKeMLfEEm
	wjscfJzzkNbhJymx2t2tku13J0ExLqMAIBFduq0ucbN7evaWhTeRe7XwGB68nPlA/VhPws7yPAm
	dMu4NyZvkZGWkqSeGDqPLhRSfnU1ZKDPaFWQtASY86m34rIqSwRSrjaKHSiZBvZvGQ7IrI2C/Dk
	cKX6Tok9aCU9Ra1H+bKV7Pfuvo9ikhUD8/C7lRYtz8XAtgj29jxpv3dxquM2cGIL5RnZNqPN8xl
	K/Ttr8WXVuRbA2rVmBCfh/Q/r0lXEPjT23K+EIHPIVx3bbztLGJ0pgVzMyImms8jZiZ+IA8TMsn
	CpQq2gDo1SLp1OvEuql5cavHLj95TKTAHNIaMb1T4wrQhaxOE313mHc6KAEBNYL2TBQ4EvmCj1n
	GGan9pqLR7GJzGu6RDUUURPbZa23aUYgCr0p2ZD+XiDtDQV+4Xibn9AVZiwpA5scfZE/Ij6L0+E
	Kv8PtLlmhVxH0kubtjgft9Dk8UI+fQUhOeYZDUQ+BazsrZplLCddOERlCbSWvSGMC1N4QYA4u1z
	URIpFJM+SHcxM3SuJgRUHGpj5fL7oLhmbaKRmJkLPVKhypmp4z3AjjYjdBEs6CAJOMSpLle5TXb
	TfTS55UYloxunvIqa8URf7PliwDvp+0rZKqm+6IN7p2LKUnHXeG7j1HcP09Hw+jqhg/hCx1KD51
	pKg2LZA0EHSJronZ2JmxJI3cieLPoqp6eb5JH4aOBSz9qY846H5vxXPSVLUggwVSbi+336wVbLe
	v0wsGWK9JAY+1+vHW/jCIDq18UB6CW0rQ4k/S4v+aVALM2UHPglEjie0m95iNs6x2PQqRKOjdWl
	M8guW/AoW1z8=
X-Received: by 2002:a05:6402:510f:b0:6c7:81ec:21ef with SMTP id 4fb4d7f45d1cf-6ccafd53fa0mr773192a12.32.1797585141092;
        Fri, 18 Dec 2026 01:12:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff2fe.dip0.t-ipconnect.de. [84.175.242.254])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm3757851a12.31.2026.12.18.01.12.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:20 -0800 (PST)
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
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Linus Walleij <linusw@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>
Subject: [PATCH net-next v5 2/4] net: dsa: hold the device a queued FDB event is reported to
Date: Fri, 18 Dec 2026 10:12:17 +0100
Message-ID: <20261218091219.1546567-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218091219.1546567-1-julius@bairaktaris.de>
References: <20261218091219.1546567-1-julius@bairaktaris.de>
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

The report goes to orig_dev since commit 93c798230af5 ("net: dsa: call
SWITCHDEV_FDB_OFFLOADED for the orig_dev").

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Found by an LLM review (Claude) of a DSA FDB change of mine. In QEMU
with KASAN, with dsa_loop given FDB operations, assisted learning on
the CPU port and a 500 ms delay in its FDB add (test-only changes),
deleting a veth bridge port right after an address was learned on it
gives the report above in 3 of 3 boots, and nothing with this change
in 3 of 3 boots.

v5:
- No code change. Rebased on net-next d3b2e59b37b1; the Fixes tag is
  named in the message. Deleting the port behind five queued additions
  took 0.05 to 0.06 s, and the use-after-free reproduction stayed
  clean, in 3 boots each.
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
v4: https://lore.kernel.org/all/20261206092438.95580-3-julius@bairaktaris.de/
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

