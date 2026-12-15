Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314864;
	b=wsN27J4t2WsAvGNtNy+9543BzW3e6E7KFAcKhx+Ce7yWSVQc1E7jylkpd7bwtdvk1/Lm
	 mwxy9gCSDjDP4pSRv3Kc7YFoBTeeju2FJ8H8GriO60MR4fZAu2MYx9FTGWgcUUPCfpwOZ
	 NVSdYmBd1ctISdlNMNn1ymse/MTX1UN5YqF3BGIzToeFwQfDVp70sl51CjiUocB/5WTNi
	 ro/bisGl+aOMgG8LaJv5yXQfciIuLaJ/Js5W5aB+iz4mnF7S3V9IuR9PR47YoavA4O45B
	 mBVsTcEJA7Omsac6NFx2LRJOQrpHpg0f3FexCsiy4PgE1mOQ1GUaIXAYG/7WWyRKzSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314864;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=po3fY4MGXx1Rwbpw/wsbRnReppmxHcAbKHnYO317PmA=;
	b=DqA3C9kV0yLh6rtdYfdjSGr7pzrZItiKcH+OMbTE6LABLbh+ALOOq+Ii419zdqZsof+M
	 vfJ/hDO/tPA2G6FXGuDbl04VPzTWqM2mj3qeO9uY+SDOYpaZszlBsmizgALmcKVUT3AvB
	 QtELzohZF5Jjd2ZQlOrVAx179b9Sz6WXuiPpUACpiaLWnsDgloXElKwxFZErC4gs3h9j3
	 Vq3VfEU+UmQXE5IlKqtfprQdgpggA2W5A2speyP/6oGo5X45lZiTuyI3dR/x71egFNT4E
	 P7cZ4NfB3bJ+jJ3e6+8x1fn29KejGf4GeVcLOus1K3iOiYP7qEeNSWcg9/KQzfu/I1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jYGGUjng;
	arc=none smtp.remote-ip=91.218.175.81
Received: from mta0.migadu.com (out-81.mta0.migadu.com [91.218.175.81])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35CC606A33C
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 06:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35CC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jYGGUjng
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=y8Kf/xyPpk/kDUSBJ3SyKM7CHCg/wlCL1Hng9qRnBxk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797314860; v=1; x=1797919660;
 b=jYGGUjngb0R93LuCQLfR3p5E50y8rPOF+wxjEjF+6dDy/IDGElXO90maL/PRSWidFZMud72m
 wnAvEzUcHrTd7COZOPDq/b1HRcRQvRt7vYY5UKwo571aWGF6EJg4zhGkS0FaMXU/hETumSWlNWw
 NKmOYjcHO+tDdsoLPPGyYq/0=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 3a0a1ea21696e247;
	Tue, 15 Dec 2026 06:07:40 +0000
X-Mizu-Trace-ID: 3a0a1ea21696e247
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Tue, 15 Dec 2026 14:06:41 +0800
Subject: [PATCH net-next 3/3] selftests: bonding: add tests to verify
 updelay is honored
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-bond_balance_rr-v1-3-9a19f8aedac3@kylinos.cn>
References: <20261215-bond_balance_rr-v1-0-9a19f8aedac3@kylinos.cn>
In-Reply-To: <20261215-bond_balance_rr-v1-0-9a19f8aedac3@kylinos.cn>
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Willem de Bruijn <willemb@google.com>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Jonathan Toppins <jon.toppins+linux@gmail.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, 
 Jay Vosburgh <jay.vosburgh@canonical.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.16.0

From: Hangbin Liu <liuhangbin@kylinos.cn>

Bonding.rst 13.1 has two halves: ignore updelay when the bond has no
active links (covered by the recovery tests), and honor updelay when
at least one slave is active. The second half was not tested.

Add test_honored_updelay(), run only when updelay > 2000ms so there
is enough time to observe the intermediate state: A slave that skips
updelay while another link is active would fail the checks.

Also switch recovery-updelay.sh from net/forwarding/lib.sh to
net/lib.sh. The test does not use the forwarding topology helpers,
and net/lib.sh is enough for lag_lib.sh's recovery path.

Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 .../selftests/drivers/net/bonding/lag_lib.sh       | 49 +++++++++++++++++++++-
 .../drivers/net/bonding/recovery-updelay.sh        |  8 ++--
 2 files changed, 51 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/bonding/lag_lib.sh b/tools/testing/selftests/drivers/net/bonding/lag_lib.sh
index f2e43b6c4c81..71852d5a7916 100644
--- a/tools/testing/selftests/drivers/net/bonding/lag_lib.sh
+++ b/tools/testing/selftests/drivers/net/bonding/lag_lib.sh
@@ -140,8 +140,50 @@ create_bond()
 	ip netns exec ${CLIENT} ip addr add ${CLIENTIP}/24 dev bond0
 }
 
+test_going_back()
+{
+	local ns="$1"
+	local dev="$2"
+	[[ "$(ip -n $ns -d -j link show $dev | \
+		jq -r '.[].linkinfo.info_slave_data.mii_status')" == "GOING_BACK" ]]
+}
+
+test_honored_updelay()
+{
+	local rc
+
+	# Test A: 2 ports enslaved at the same time. After a while,
+	# one port down (eth1 already down in previous testing), then up,
+	# the updelay should be honored
+	ip netns exec ${SWITCH} ip link set eth1 up
+	sleep 1
+	# The link state from DOWN to GOING_BACK
+	test_going_back ${CLIENT} eth1
+	rc=$?
+	check_err $rc "honored updelay A: link eth1 should be GOING_BACK"
+
+	# Test B: one port enslaved, after 2s, second port enslaved (we set
+	# eth1 nomaster and then enslave), updelay should be honored.
+	ip netns exec ${CLIENT} ip link set eth1 nomaster
+	sleep 2
+	ip netns exec ${CLIENT} ip link set eth1 master bond0
+	sleep 0.5
+	test_going_back ${CLIENT} eth1
+	rc=$?
+	check_err $rc "honored updelay B.1: link eth1 should be GOING_BACK"
+
+	ip netns exec ${SWITCH} ip link set eth1 down
+	sleep 0.5
+	ip netns exec ${SWITCH} ip link set eth1 up
+	sleep 1
+	test_going_back ${CLIENT} eth1
+	rc=$?
+	check_err $rc "honored updelay B.2: link eth1 should be GOING_BACK"
+}
+
 test_bond_recovery()
 {
+	local delay="$6"
 	RET=0
 
 	create_bond $@
@@ -161,6 +203,11 @@ test_bond_recovery()
 
 	local rc=$?
 	check_err $rc "Bond failed to recover"
-	log_test "$1 ($2) bond recovery"
+
+	if [ "$delay" -gt 2000 ]; then
+		test_honored_updelay
+	fi
+
+	log_test "$1 ($2) bond recovery updelay $delay"
 	lag_reset_network
 }
diff --git a/tools/testing/selftests/drivers/net/bonding/recovery-updelay.sh b/tools/testing/selftests/drivers/net/bonding/recovery-updelay.sh
index 6b2e2f2ed889..1858270966c6 100755
--- a/tools/testing/selftests/drivers/net/bonding/recovery-updelay.sh
+++ b/tools/testing/selftests/drivers/net/bonding/recovery-updelay.sh
@@ -18,14 +18,12 @@
 #  +-------------+       +-----------+
 #     172.20.2.1           172.20.2.2
 
-
-REQUIRE_MZ=no
-REQUIRE_JQ=no
-NUM_NETIFS=0
 lib_dir=$(dirname "$0")
-source "$lib_dir"/../../../net/forwarding/lib.sh
+source "$lib_dir"/../../../net/lib.sh
 source "$lib_dir"/lag_lib.sh
 
+require_command jq
+
 cleanup()
 {
 	lag_cleanup

-- 
2.56.0

