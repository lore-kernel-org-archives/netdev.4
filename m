Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163631;
	b=mkpj6Ilqmz7H6+AVZPJpYD+Xyo3KElR7fC8JcvovfRsel9goqvOQSfP7Lb6iRCMFlPjn
	 bz6QqLcnk11eybSp5wfACukBWa8nxZRLTK2OV9lVfQGftdIOIBRUDxn3Wq6UyoCWNku3N
	 cK8yg7fYuzn19duc/3dE7KMoVZYd5rWugZkytRrOW1QowoUQ6KD22rbgTP8z2hgmSQLa0
	 C35DZDmHGFnBR1Oty3olljkrExFEA0YsUl9EnnLU09mtPTbGFmJleXHZymCpMEbdwfytA
	 ofoMhdmMcOLa+FTMNIuoa5RwQJxzVU/a+mPmuwpyXZdTjpCD+YPy2dNM4ofe7hPbnQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZgZXxEa9mJNU2lTXHKCtbocLwdXcyF39s7VlT0zSaTI=;
	b=br2HvSUfCqgpv3lrYTKhIVFtw8ZFfsfgsOc4chTthG1EgFTZ+jutLpKQEUvWnk3y7bjJ
	 6YHOTEFqElnwiowbpeim5htY5x8nSYAOXpVINwpJNhPZ+E8CS1PF7LjkC0NsP08lvvtm6
	 b8lJ9502wCJ6H+OQ8kF800Vx8vxjFOVMMwXw1e0f6QBm7HdNEjgFwwTqRJ71ShSlh1zuq
	 fXWn3mUIDo9GdEcFH3wBbOIgXWoXz2qTMHiSLsWPHW/jQdy6nhvdxYStvUVZZiBYmVp0v
	 kbkkuauUnWm9+hU9ZgSgVY0XzbJX+stFBkQSndJ1EzNaAotywNHk0oQGEiTshIWp5GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=yAaouocY;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA749606A32E
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 12:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA749606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=yAaouocY
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94a7cf5badbso324407885a.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 04:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797163630; x=1797768430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZgZXxEa9mJNU2lTXHKCtbocLwdXcyF39s7VlT0zSaTI=;
        b=yAaouocYppWlHNhMc9wcqL7SfjDqsWTshGDCJX6AqoxDLS1aIvX3fkW5TAHz3xbU2S
         YXBLOzQeB0xYQMYaxwVt/dOE7kQaVP4ct+bw1BusUbKVrBvxepK9Qd3kdb98/opEotly
         PIIIJwjGzWt6Yr2RAYgPOEDeHGwovz5KKondw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797163630; x=1797768430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZgZXxEa9mJNU2lTXHKCtbocLwdXcyF39s7VlT0zSaTI=;
        b=Kb6QhuUyG6+hBz2I3bwMd25fqtIsNTMMAH8MldQCTmcK3vCOjwWu7ZcxAHYR4B8VMQ
         ZJ6vZbiFrfKQT/uPhVWJGrSGQCvAV02HYpxskpc0eeQRQae5eApbKMBfEF7+52JTiFRK
         Qhh03bE5BWoiGLuYL62xLIx7UXX9shTeF3Xz2tGHIg1/DY6l8L4ET1/f3kBmZnWXuHVr
         FPTBk3BOw0ZUddJhslkd/lxZ8KzxLGFVnmLKzNlgPbGc0Nbvmtb5od/Md2SLfrg1+eOI
         5w9cfgwp21mXXtFFvrVqqOcIiXiTUiOdq+tKmGbEXHV25JN8B7aHd5uPdq+0AU75q7+D
         xm1A==
X-Gm-Message-State: APuU4Z8Sno/lQ0H4G4f9K63VNZ+mJsApFNW+ZDryYqRdI+TMy62fw+hC
	rpAwewYykFtEfC8s4BSVgdY8kvfeH3ugBg9eVQq5qOwpLmEsQzWW7Wy0eaFKPku+BT/wWNlmVsO
	+UAgMag==
X-Gm-Gg: AZFdTZe7u7ccqPj+a+8m8GfV5R7gmQ6g8bV51crCQOw8L1otvWsLJW/NU9UetFcylNS
	Ox1oz/JYq08LyDEhp1/0Y6ScvYJruBOp5hq8gAry803jOTKaTMSVj5Ur8ur5mSJxI4ach8e4eMO
	Y8B5pIBLk55exAV1wN2YIcy9JF/326v8EghjmQ+j/xlw/FsSQZtW5bCIL7gMoOdaBzyfw7s0+DF
	SPoFdqc25hyEECxMI1pePDm4K+1OHJrmvKUqS4Tcyiews0PUeSPPhuZe764dhRaUwcdgJXY7Cp1
	8suwbCNayTeupPMKnVimPLRKPA09cCMXm3VnwWxm4k9XHFYwfekt3zp4nWv7acLtQfuh46qr3Cl
	9AyDnDdSaCzJhnxIb4OnPW77l6ELLSPuc/Z+1SZOzy5uijXYKU0GhwonZ/uGIaD7E4TQtQSwnZJ
	nSz/D+cCExkCqyZDICqnqBWXbXnO4T9lV3fClCCp+HD7OnYtVCg5qVYSA6hUvBA5sNTP3msiyoK
	NjXeutCrYpB0+9Ld8xXshp8V/ULpPD2GpZegC2WacsBUeJdSS0vpfihqSOmv/A4xrUF+Zmepjy2
	70yIS970D+VQI/LDB7XjBWmGWGeyOaTCAsu2vhIQMjB33HMhRstJWcNysaTbRV4AMSrOla9C6Ip
	9bSz4BXg9o5lr+T5WgvnvecMBkpJvyO7jJLHXxwhG5ggdeXZFrpvuIfiTmxEBdGH0Ul3xfgMuvR
	COw7Do0oNW/JiOK/5i9JacMJB9JdYwY4CQLzZpZh2wIdR7QgwvQvWcfNZnRAXkFHE=
X-Received: by 2002:a05:620a:1a18:b0:93e:618f:8127 with SMTP id af79cd13be357-94af85aff05mr795039585a.8.1797163629770;
        Sun, 13 Dec 2026 04:07:09 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm139727685a.23.2026.12.13.04.07.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:07:07 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kselftest@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Victor Nogueira <victor@mojatatu.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [RFC PATCH net-next 2/2] selftests: netdevsim: exercise the modelled transmit ring
Date: Sun, 13 Dec 2026 07:06:44 -0500
Message-ID: <netdevsim_tx_ring_model.v1.r0.20261213064947-2@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <netdevsim_tx_ring_model.v1.r0.20261213064947@mojatatu.com>
References: <netdevsim_tx_ring_model.v1.r0.20261213064947@mojatatu.com>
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

Fill a small ring and check that the queue stops and the qdisc holds the
excess, drive completions and check that the qdisc drains, then force
NETDEV_TX_BUSY and check that the skb is requeued rather than dropped and
is delivered once the ring drains.

Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 .../selftests/drivers/net/netdevsim/Makefile  |   1 +
 .../drivers/net/netdevsim/tx-ring.sh          | 123 ++++++++++++++++++
 2 files changed, 124 insertions(+)
 create mode 100755 tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh

diff --git a/tools/testing/selftests/drivers/net/netdevsim/Makefile b/tools/testing/selftests/drivers/net/netdevsim/Makefile
index bb90fe89d9a1..4b77a2adf669 100644
--- a/tools/testing/selftests/drivers/net/netdevsim/Makefile
+++ b/tools/testing/selftests/drivers/net/netdevsim/Makefile
@@ -15,6 +15,7 @@ TEST_PROGS := \
 	peer.sh \
 	psample.sh \
 	tc-mq-visibility.sh \
+	tx-ring.sh \
 	udp_tunnel_nic.sh \
 # end of TEST_PROGS
 
diff --git a/tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh b/tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh
new file mode 100755
index 000000000000..2dc8ecbc7382
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh
@@ -0,0 +1,123 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Exercise netdevsim's modelled transmit ring: the queue stops when the
+# modelled ring is full, the qdisc holds the excess, an explicitly written
+# completion drains it, and a forced NETDEV_TX_BUSY is requeued (not dropped)
+# and delivered later.
+
+source "$(dirname "$0")/../../../net/lib.sh"
+
+NETDEVSIM_PATH=/sys/bus/netdevsim
+DEBUGFS_PATH=/sys/kernel/debug/netdevsim
+DEV1_ID=$((256 + RANDOM % 256))
+DEV2_ID=$((512 + RANDOM % 256))
+DEV1=""
+DEV2=""
+RING=8
+
+modprobe netdevsim 2>/dev/null || true
+
+cleanup()
+{
+	[ -n "$DEV1" ] && tc qdisc del dev "$DEV1" root 2>/dev/null
+	echo "$DEV1_ID" > "$NETDEVSIM_PATH/del_device" 2>/dev/null
+	echo "$DEV2_ID" > "$NETDEVSIM_PATH/del_device" 2>/dev/null
+}
+trap cleanup EXIT
+
+qlen()
+{
+	tc -s qdisc show dev "$DEV1" | sed -n 's/.* backlog [0-9]*b \([0-9]*\)p.*/\1/p'
+}
+
+send()
+{
+	local n=${1:-1}
+	local i
+
+	for ((i = 0; i < n; i++)); do
+		echo x > /dev/udp/10.10.0.2/9
+	done
+}
+
+drain()
+{
+	local i
+
+	for ((i = 0; i < 64; i++)); do
+		[ "$(qlen)" -eq 0 ] && return 0
+		echo "$RING" > "$DEBUGFS_PATH/netdevsim$DEV1_ID/ports/0/tx_complete"
+		sleep 0.02
+	done
+
+	[ "$(qlen)" -eq 0 ]
+}
+
+port_name()
+{
+	local id=$1
+	local name
+	local i
+
+	# udev renames a new netdevsim port; the sysfs directory follows, so
+	# wait for a name that actually exists under /sys/class/net.
+	for ((i = 0; i < 20; i++)); do
+		name=$(ls "$NETDEVSIM_PATH/devices/netdevsim$id/net/" 2>/dev/null | head -1)
+		[ -n "$name" ] && [ -e "/sys/class/net/$name" ] && {
+			echo "$name"
+			return 0
+		}
+		sleep 0.1
+	done
+
+	return 1
+}
+
+echo "$DEV1_ID" > "$NETDEVSIM_PATH/new_device"
+echo "$DEV2_ID" > "$NETDEVSIM_PATH/new_device"
+check_err $? "failed to create the netdevsim devices"
+
+DEV1=$(port_name "$DEV1_ID")
+DEV2=$(port_name "$DEV2_ID")
+check_err $? "failed to find the netdevsim ports"
+
+exec {NETNS}</proc/self/ns/net
+IF1=$(cat /sys/class/net/"$DEV1"/ifindex)
+IF2=$(cat /sys/class/net/"$DEV2"/ifindex)
+echo "$NETNS:$IF1 $NETNS:$IF2" > "$NETDEVSIM_PATH/link_device"
+check_err $? "failed to link the netdevsim devices"
+
+ip link set dev "$DEV1" up
+ip link set dev "$DEV2" up
+ip addr add 10.10.0.1/24 dev "$DEV1"
+ip neigh add 10.10.0.2 lladdr 02:11:22:33:44:55 dev "$DEV1" nud permanent
+
+tc qdisc add dev "$DEV1" root fq_codel limit 1000
+check_err $? "failed to install the qdisc"
+
+ethtool -G "$DEV1" tx "$RING"
+check_err $? "failed to set the tx ring size"
+
+# Fill the ring: the queue stops and the qdisc parks the excess.
+send $((RING * 4))
+sleep 0.2
+[ "$(qlen)" -gt 0 ]
+check_err $? "the qdisc parked nothing with a full ring"
+
+# Completions free slots; the qdisc drains as they appear.
+drain
+check_err $? "the ring did not drain after the completions"
+
+# A forced busy return leaves the skb to the qdisc, which requeues it.
+echo 1 > "$DEBUGFS_PATH/netdevsim$DEV1_ID/ports/0/tx_busy"
+send 1
+sleep 0.2
+[ "$(qlen)" -ge 1 ]
+check_err $? "a forced NETDEV_TX_BUSY did not requeue the skb"
+
+echo 0 > "$DEBUGFS_PATH/netdevsim$DEV1_ID/ports/0/tx_busy"
+drain
+check_err $? "the requeued skb did not drain"
+
+exit "$EXIT_STATUS"
-- 
2.43.0

