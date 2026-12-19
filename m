Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707784;
	b=Wg5ddWQwEO0DyniloEb5yH4636hNbydvvGsgKgXc7WQrqWjXwoA4df5NeJNJI91UijJq
	 bqrp2+4SRn1v2L195AWwLQf1rpeMqYm4IflCvhfxZv4IsUztWYYLsnGIpulxvhBTMB7oY
	 +MXrKjE/wSuBccRPg9HKE/M4P6CGdc3WOntWg5rpYradppNjGw0uHug7ScZWZmrX9cTcL
	 yfZF4U6zW77XCiNBuaYwiaN59wxd7sq50rKaRX8CvsXIlJLsvWsNXQPXQdsQANoZY4Hiu
	 jq2EQLBM8T+KFOHPL7pKurKKMMu6rGTIAbee+V2eweqAe2a50qDXsfQTw9mPlOr2Isw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ad/5Q3xBX7iR/36597wIS+QUwMcFTvj4MQcwEe58Q+s=;
	b=nMypdgq433oRu+f9cn+cpgXGpADnQg7DBJ7yZc5yTd0WdnvfGOOq5yq+x/NBansebowo
	 +XAdnP8XzlhVkZV0twfmAuePj/vNl1PQPk9GBB9qi1Z3plISodMu3mzzFyFbDg3su8Vt3
	 kdjlYdWqZW+VDAITAZme4SmWseaaEJ07WTItWmhgfKrouGn6xCD6gb7MhTkYCzscpkV7w
	 Q4RLyCUD9LTkLlfm7p41Sb52VfVauxsQCrNMPKnSIn9ikuzUGm24NNaQODpj0TfvNT5sI
	 B8HmTp/cO2h5EZ2WCoiSZGpj5vSyODKiVj6ifOxN5/uzk7Vpud2GtrAm3H3dY7HN8fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=heapracer.io;
	spf=pass smtp.mailfrom=heapracer.io;
	dkim=pass header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="AMi/Y5rp";
	arc=none smtp.remote-ip=74.125.230.193
Received: from mail-qk2-f1.google.com (mail-qk2-f1.google.com [74.125.230.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F42606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 19:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F42606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=heapracer.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heapracer.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AMi/Y5rp
Received: by mail-qk2-f1.google.com with SMTP id d75a77b69052e-5607045304cso123091cf.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=heapracer-io.20260707.gappssmtp.com; s=20260707; t=1797707783; x=1798312583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ad/5Q3xBX7iR/36597wIS+QUwMcFTvj4MQcwEe58Q+s=;
        b=AMi/Y5rpI6FIK+JJZfPEiBMwVsKoFDOFWolBs3MBAY/u+dW1gE97KhJxQowspoh5k3
         Z9mJ812g9u5YZ61j3tiEMigXcpK+v7LVuX0NypkxOvQ2rE2ZdibOEtqMuHrjMzj+MiRN
         1gPEhdHUyCD16BSfBacF7BuOT6jtRM5w8qUXOLEyDRlrmiHmaxeo+JH+AFQ1Y6ZwqUVo
         LHyhfzpMq9CAYIna+MQZuY/IHIupX7flsGGVl7WS1oOdvI89Yd/TeEP9AaQrHf8Ap/sl
         o1EsK7a1hU/H9qema3ozb1qO4Uc81r8vycbKTbE1Nti5gXmk3DMKX5eCMrhhPNTrfODd
         9pgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797707783; x=1798312583;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ad/5Q3xBX7iR/36597wIS+QUwMcFTvj4MQcwEe58Q+s=;
        b=aZxFv583um19HLPUUSjwbz//oXHQ3NhHmLm2vamKwmEUB0NFlQZynjwaItYQgvjSdm
         QSphf+6c13Yz7MGcyYnYeJu0/nm02OCLDfHcSG3VcHEePQ9Fe/QSXkEB2jyxVlZu4aLr
         nZp0jryA7521spNMz7yPvHO1lRwKsAkEgMDUuL3x7a9hIOmaHFs6q+ggznlllXetRKrX
         G4EtlQtJimRlraE11qMkdxRGhPNmT3JJFb9CMY82ItHjY06k/CYf8bN8+eXPMGDDpV0F
         /Cc+THMwN33n16Yn78AGIy8c+VYFond5jaK4PumN8e23+zLklqbMh8W1S1aBFRRrH2i4
         B9ew==
X-Forwarded-Encrypted: i=1; AL+hErHOqNrLTPdPpiwcvZMMBAFl6Ns4D/aDMbJPjGTw+dA0gFPWe5jPf0mKCnfQcMByrpze5FVujjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzVnOSYz1F+iGXcI3EwKvj13yQOVuI1arkVLNKQQWBv5a0qksO
	I6FfMveqsU3S6MFdCqUVKtk+ngva4cJLW3TU9w+8dvyeszHSiT+WiAOIf1DklIGxCxEC
X-Gm-Gg: AZFdTZfXCEhCTNEeRvmeE3TFdFRa9f91iJN/6HR7HUWwlPx55hCHhp4CsqoHYxeEJ7p
	hFYhNNr8T62pNXwppRq3lz2L7UDjbQ49uhwHtU/V7tQbStATpTueZJlNC5zZeo2YttIvp4v4SlG
	b+iw9lmeu6mGcJ1cod0MRpBB5ZsKvzd7rd6AJwIWPsJsH0DU3owP7UqgKmrk1GGEPF1TW/nZnoD
	ed6jFeQa43AzoR/3U+B6GAcfTHlOQWQxt9EY2bF/MEHpA30gmhUa72P8YFKtYYJMqErHGLpg+zy
	GzY/CnHsfBvTgcYgc/PF7G+O7krVo70Bm/cHKXhFIXZdqt1bq0qqOKIO5w0QKUCYK5Y7WCVeOB/
	y9cZ1qrrHvhN+hfTGT1kjOtVPXQuIAs81wsr0u/raGT2HEscpZNgJvJRVj4ny7oPuiZgZcv6YDM
	zw0ty6keobv+aZoBSpyBfjqqTTo2Awx38ItAZWewpmCW5yPdhLXmm5QBLQE92HwreTT1Y+xQL8N
	vWYzjq8ism4yIBh2aZtklfVlHjqkMONlKJOrERM6WL9HRE8lKK22TEKS1q8BVX7baBk2fEIzcdB
	QypFldnsu9NE/JhsUbji+USA2405Yps=
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr56471031cf.0.1797707783291;
        Sat, 19 Dec 2026 11:16:23 -0800 (PST)
Received: from heapracer.io ([152.232.133.162])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a6988fasm21462221cf.28.2026.12.19.11.16.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:16:22 -0800 (PST)
From: Xin Yi Hsu <xy@heapracer.io>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] wireguard: device: fix UAF from netif_carrier_off() on netns exit
Date: Sat, 19 Dec 2026 19:16:21 +0000
Message-ID: <20261219191621.174775-1-xy@heapracer.io>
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
Content-Transfer-Encoding: 7bit

When a WireGuard interface is created in netns A and moved to netns B,
wg->creating_net continues to point to A without holding a reference on A.
If the interface is unregistered in B concurrently with A exiting,
netdev_run_todo() drops RTNL, transitions dev->reg_state to
NETREG_UNREGISTERED, runs linkwatch_sync_dev(), and passes the final
netdev_refcnt_read(dev) == 1 check before invoking wg_destruct().

wg_destruct() then blocks on rtnl_lock() before deleting the device from
the global device_list, while cleanup_net() for netns A holds RTNL and
executes wg_netns_exit_rtnl():

  CPU 0 (del in netns B)              CPU 1 (cleanup_net for netns A)
  ----------------------              -------------------------------
  unregister_netdevice_many_notify()
    reg_state = NETREG_UNREGISTERING
  netdev_run_todo()
    __rtnl_unlock()
    reg_state = NETREG_UNREGISTERED
    linkwatch_sync_dev(dev)           rtnl_lock()
    netdev_wait_allrefs_any()         wg_netns_exit_rtnl(netA)
    BUG_ON(refcnt != 1) [passes]        list_for_each_entry(device_list)
    wg_destruct(dev)                      netif_carrier_off(wg->dev)
      rtnl_lock() [blocks]                  -> linkwatch_add_event()
                                            -> netdev_hold(dev) [1 -> 2]
                                      rtnl_unlock()
      list_del(&wg->device_list)
      free_netdev(dev)
    kobject_put()
      -> netdev_release() -> kvfree(dev)

  [later, on linkwatch_event or neighboring lweventlist removal -> UAF]

Because netif_carrier_off() only ignores NETREG_UNINITIALIZED devices, it
can queue dev->link_watch_list onto lweventlist and acquire a new
netdev_hold() after netdev_run_todo() has already finished
linkwatch_sync_dev() and checked the final refcount. Once wg_destruct()
unblocks and kobject_put() invokes netdev_release() to free the net_device
while still linked on lweventlist, subsequent linkwatch list operations
and linkwatch_event() trigger a slab-use-after-free and page fault:

  BUG: KASAN: slab-use-after-free in __list_del_entry_valid_or_report
  Workqueue: netns cleanup_net
   linkwatch_clean_dev
   linkwatch_sync_dev
   netdev_run_todo
  BUG: unable to handle page fault
  Workqueue: events_unbound linkwatch_event
  RIP: 0010:__linkwatch_run_queue

Guard netif_carrier_off(wg->dev) in wg_netns_exit_rtnl() with
READ_ONCE(wg->dev->reg_state) == NETREG_REGISTERED. Since
wg_netns_exit_rtnl() holds RTNL and the NETREG_REGISTERED to
NETREG_UNREGISTERING transition is serialized by RTNL in
unregister_netdevice_many_notify(), a device observed as NETREG_REGISTERED
cannot start unregistering until RTNL is released, so any queued linkwatch
event is accounted for (either by normal linkwatch processing or by
linkwatch_sync_dev()) before netdev_run_todo()'s final refcount check.
Because netdev_run_todo() later writes NETREG_UNREGISTERED under
netdev_lock() without RTNL using WRITE_ONCE(), READ_ONCE() pairs with that
concurrent update.

The remaining cleanup in wg_netns_exit_rtnl() (clearing wg->creating_net,
reinitializing sockets to NULL, and clearing peer endpoint dst caches) is
kept intact so references to the exiting namespace are still cleared while
the device waits in netdev_run_todo().

For stable backports prior to v6.9 where net_device::reg_state is still a
bit-field that READ_ONCE() cannot take, check !wg->dev->dismantle (set
under RTNL when unregistration starts) instead.  Prior to
commit 60a25ef8dacb ("wireguard: device: use exit_rtnl callback instead
of manual rtnl_lock in pre_exit"), this applies to wg_netns_pre_exit()
under its rtnl_lock().

Testing: Reproduced on an unmodified KASAN-enabled v7.4-rc7 kernel in
QEMU/KVM (no kernel modifications, injected delays, or error injection)
using an unprivileged userns/netns reproducer (available privately to
maintainers on request): 3/3 runs hit the KASAN slab-use-after-free and
page fault without this patch.  With this patch applied, built with W=1
(0 warnings) under KASAN, PROVE_LOCKING, DEBUG_MUTEXES,
DEBUG_ATOMIC_SLEEP, and NET_DEV_REFCNT_TRACKER, the reproducer completes
cleanly with no KASAN, lockdep, or netdev refcount-tracker warnings
(wireguard selftests were not run).

AI-assisted tooling (Kestrel static analysis and LLM-assisted patch
drafting/review) was used to discover the race, generate the guard and
initial commit message, and audit the teardown paths.

Fixes: 900575aa33a3 ("wireguard: device: avoid circular netns references")
Cc: stable@vger.kernel.org # needs adjustment for <= 6.8 (see changelog)
Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
---
Per Documentation/process/security-bugs.rst, the reproducer is withheld
from public posting and is available privately to maintainers.

 drivers/net/wireguard/device.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireguard/device.c b/drivers/net/wireguard/device.c
index 67b07ee2d660..2c3de63564d9 100644
--- a/drivers/net/wireguard/device.c
+++ b/drivers/net/wireguard/device.c
@@ -419,7 +419,11 @@ static void __net_exit wg_netns_exit_rtnl(struct net *net, struct list_head *dev
 	list_for_each_entry(wg, &device_list, device_list) {
 		if (rcu_access_pointer(wg->creating_net) == net) {
 			pr_debug("%s: Creating namespace exiting\n", wg->dev->name);
-			netif_carrier_off(wg->dev);
+			/* Once unregistration starts, linkwatch could take
+			 * a reference after netdev_run_todo()'s final check.
+			 */
+			if (READ_ONCE(wg->dev->reg_state) == NETREG_REGISTERED)
+				netif_carrier_off(wg->dev);
 			mutex_lock(&wg->device_update_lock);
 			rcu_assign_pointer(wg->creating_net, NULL);
 			wg_socket_reinit(wg, NULL, NULL);
-- 
2.47.0
