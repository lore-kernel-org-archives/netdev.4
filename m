Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114435;
	b=4clpzt6GyQJuEEmou0hQRxraeYjiuKVhmtXV09qmmf0nJ+NiViEetGnBnas0JNtGyFI8
	 XurEVqDRflFjkfvrA3DYSttm3nWdfWrqf524D3nQynAtmCaL48Wm5bzTW59/hwzXjvzqS
	 UrqYJ0P8xBAgXoi/ekLgxiWCphMrArqqyl8LyXziEtXK1mLQVb6LwwB4oHGCKpzSu/NSh
	 79HBsMf8YNoXwplVRTLZnjrZbRKUiGY8wCqC1nYrgUvaq49Xusx+jdKrnYgUOWdz6K7bY
	 75f7FLPG27+PimlPhSnA4Hn/gxY+xQOvL3fsLS6L1oLWl1s8Qt0Gn3kgTPeJYddM4cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114435;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=8R95vC7w1WLQPLFcg9MNfWgUl+7iRdhSg299YW0yxgc=;
	b=T1ddaePpZkI6/suEcfgq1ewgb197zaeX8IeoI+562vfwVqWVFgBnd7xpEWkU2Vd1Yk30
	 E4ANuLe9JjwKP/5uWG800fKStMY03s7Uitlr/weWyy2KSVNlcPuWMptqKbvZiOPAF19sP
	 Zj+qUKzf17LP04Tby7yZCTOtwoOKKEQdqkdCb0neQrcYd+UfkrIvDVwi5OyntKl8qoitr
	 /sqbO/ozDGVvZ52ZEqj3uJHWezOi64L4hTzuVZMow/J6fyKZlgZTJ+FZCTBThiaiV9gck
	 MGFyR87g9iAEoTL1zhBy3Fe5Qr2JBfmnAw6XceBBSAwKrLviwLmoYh96qdyqSLXfP3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=zQNY5ynE;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405D9606A320
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 405D9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=zQNY5ynE
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=8R95vC7w1WLQPLFcg9MNfWgUl+7iRdhSg299YW0yxgc=;
	b=zQNY5ynE5Rj1Rea+/20iWJ9iLciDfsdkvorPSPkjdgPUrXCKqDiAqWAxtbX6tuo1gcnHEwAta
	Uq0GJ+hQj8BzNUfo5lJj3OJNveCWAO4E5eFC6lBHBbqz5fTyLZmHtHRRRxX6Rb/t10ljl4ij031
	963QGHiP+QUfOfTcgQbH+h8=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jw75n2bs1z12LFS;
	Thu, 24 Dec 2026 20:12:13 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 2F4744056D;
	Thu, 24 Dec 2026 20:13:46 +0800 (CST)
Received: from huawei.com (10.50.85.128) by kwepemk100014.china.huawei.com
 (7.202.194.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:13:45 +0800
From: Yue Haibing <yuehaibing@huawei.com>
To: <steffen.klassert@secunet.com>, <herbert@gondor.apana.org.au>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
	<sd@queasysnail.net>, <yumike@google.com>
CC: <netdev@vger.kernel.org>, <ipsec@lists.linux.dev>, <yuehaibing@huawei.com>
Subject: [PATCH net 3/3] selftests: net: test IPv6 ESP UDP encapsulation offload
Date: Thu, 24 Dec 2026 20:37:57 +0800
Message-ID: <20261224123757.3782888-4-yuehaibing@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224123757.3782888-1-yuehaibing@huawei.com>
References: <20261224123757.3782888-1-yuehaibing@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk100014.china.huawei.com (7.202.194.62)

Add a rtnetlink selftest case for IPv6 ESP crypto offload with UDP
encapsulation.  It configures a netdevsim device with an IPv6 outbound
ESP state using espinudp and offload, sends an ICMPv6 echo request, and
verifies the emitted packet has an outer IPv6 UDP next-header, UDP
ports 4500, and an ESP header with the expected SPI and sequence number.
The same packet checks are repeated after disabling esp-hw-offload to
cover the CRYPTO_FALLBACK path.  Without the esp6_xmit() fixes, the test
triggers a NULL pointer dereference in esp6_output_head().

Signed-off-by: Yue Haibing <yuehaibing@huawei.com>
---
 tools/testing/selftests/net/rtnetlink.sh | 181 +++++++++++++++++++++++
 1 file changed, 181 insertions(+)

diff --git a/tools/testing/selftests/net/rtnetlink.sh b/tools/testing/selftests/net/rtnetlink.sh
index 4843d474538f..93b5f6d6ebef 100755
--- a/tools/testing/selftests/net/rtnetlink.sh
+++ b/tools/testing/selftests/net/rtnetlink.sh
@@ -28,6 +28,7 @@ ALL_TESTS="
 	kci_test_bridge_promisc_sysfs
 	kci_test_ipsec
 	kci_test_ipsec_offload
+	kci_test_ipsec_offload_udp6
 	kci_test_fdb_get
 	kci_test_fdb_del
 	kci_test_neigh_get
@@ -964,6 +965,186 @@ EOF
 	end_test "PASS: ipsec_offload"
 }
 
+kci_ipsec_offload_udp6_capture()
+{
+	local dev=$1
+	local src=$2
+	local dst=$3
+	local spi=$4
+	local capfile=$(mktemp)
+	local errfile=$(mktemp)
+	local tpid
+	local out
+	local i
+
+	tcpdump -i "$dev" -nn -e -vv -c 1 -w "$capfile" \
+		'ip6 proto 17 or ip6 proto 50' 2>"$errfile" &
+	tpid=$!
+
+	for i in $(seq 1 50); do
+		grep -q "listening on" "$errfile" && break
+		sleep 0.1
+	done
+
+	ping -6 -I "$dev" -c 1 -W 1 "$dst" >/dev/null 2>&1 || true
+
+	for i in $(seq 1 20); do
+		kill -0 "$tpid" 2>/dev/null || break
+		sleep 0.1
+	done
+	kill "$tpid" 2>/dev/null || true
+	wait "$tpid" 2>/dev/null || true
+
+	if [ ! -s "$capfile" ]; then
+		rm -f "$capfile" "$errfile"
+		return 1
+	fi
+
+	out=$(tcpdump -nn -e -vv -r "$capfile" 2>/dev/null)
+	rm -f "$capfile" "$errfile"
+
+	echo "$out" | grep -Fq "next-header UDP (17)" || return 1
+	echo "$out" | grep -Fq "$src.4500 > $dst.4500" || return 1
+	echo "$out" | grep -Fq "UDP-encap: ESP(spi=$spi,seq=0x1)" || return 1
+	return 0
+}
+
+kci_test_ipsec_offload_udp6()
+{
+	local ret=0
+	algo="aead rfc4106(gcm(aes)) 0x3132333435363738393031323334353664636261 128"
+	srcip=2001:db8:123::3
+	dstip=2001:db8:123::4
+	sysfsd=/sys/kernel/debug/netdevsim/netdevsim0/ports/0/
+	sysfsf=$sysfsd/ipsec
+	sysfsnet=/sys/bus/netdevsim/devices/netdevsim0/net/
+	probed=false
+	esp6_offload_probed_default=false
+
+	if ! command -v tcpdump >/dev/null || ! command -v ethtool >/dev/null; then
+		end_test "SKIP: ipsec_offload_udp6 requires ethtool and tcpdump"
+		return $ksft_skip
+	fi
+
+	if lsmod | grep -q esp6_offload; then
+		esp6_offload_probed_default=true
+	fi
+
+	if ! mount | grep -q debugfs; then
+		mount -t debugfs none /sys/kernel/debug/ &> /dev/null
+	fi
+
+	if [ ! -w /sys/bus/netdevsim/new_device ] ; then
+		run_cmd modprobe -q netdevsim
+		if [ $ret -ne 0 ]; then
+			end_test "SKIP: ipsec_offload_udp6 can't load netdevsim"
+			return $ksft_skip
+		fi
+		probed=true
+	fi
+
+	echo "0" > /sys/bus/netdevsim/new_device
+	while [ ! -d $sysfsnet ] ; do :; done
+	udevadm settle
+	dev=`ls $sysfsnet`
+
+	ip -6 addr add $srcip/64 dev $dev nodad
+	ip link set $dev up
+	run_cmd ethtool -K "$dev" loopback on >/dev/null 2>&1
+	if [ $ret -ne 0 ]; then
+		end_test "FAIL: ipsec_offload_udp6 can't enable loopback"
+		return 1
+	fi
+	if [ ! -d $sysfsd ] ; then
+		end_test "FAIL: ipsec_offload_udp6 can't create device $dev"
+		return 1
+	fi
+	if [ ! -f $sysfsf ] ; then
+		end_test "FAIL: ipsec_offload_udp6 netdevsim doesn't support IPsec offload"
+		return 1
+	fi
+
+	ip -6 x s flush ; ip -6 x p flush
+
+	run_cmd ip -6 x p add dir out src $srcip/128 dst $dstip/128 \
+	    tmpl proto esp src $srcip dst $dstip spi 9 \
+	    mode transport reqid 42
+
+	run_cmd ip -6 x s add proto esp src $srcip dst $dstip spi 9 \
+	    mode transport reqid 42 $algo sel src $srcip/128 dst $dstip/128 \
+	    encap espinudp 4500 4500 0.0.0.0 offload dev $dev dir out
+
+	if [ $ret -ne 0 ]; then
+		end_test "FAIL: ipsec_offload_udp6 can't create SA"
+		return 1
+	fi
+
+	lines=`ip -6 x s list | grep -c "crypto offload parameters: dev $dev dir"`
+	if [ $lines -ne 1 ] ; then
+		check_err 1
+		end_test "FAIL: ipsec_offload_udp6 SA offload missing from list output"
+	fi
+
+	ip -6 neigh add $dstip dev $dev lladdr 00:11:22:33:44:55 nud permanent
+	if ! kci_ipsec_offload_udp6_capture "$dev" "$srcip" "$dstip" \
+	     "0x00000009"; then
+		check_err 1
+		end_test "FAIL: ipsec_offload_udp6 bad UDP/ESP packet"
+	fi
+
+	lines=`grep -c "SA count=1 tx=1" $sysfsf`
+	if [ $lines -ne 1 ] ; then
+		check_err 1
+		end_test "FAIL: ipsec_offload_udp6 packet not transmitted"
+	fi
+
+	ip -6 x s flush
+	ip -6 x p flush
+	lines=`grep -c "SA count=0" $sysfsf`
+	if [ $lines -ne 1 ] ; then
+		check_err 1
+		end_test "FAIL: ipsec_offload_udp6 SA not removed from driver"
+	fi
+
+	run_cmd ethtool -K "$dev" esp-hw-offload off >/dev/null 2>&1
+	if [ $ret -ne 0 ]; then
+		end_test "FAIL: ipsec_offload_udp6 can't disable hw offload"
+		return 1
+	fi
+
+	run_cmd ip -6 x p add dir out src $srcip/128 dst $dstip/128 \
+	    tmpl proto esp src $srcip dst $dstip spi 10 \
+	    mode transport reqid 43
+
+	run_cmd ip -6 x s add proto esp src $srcip dst $dstip spi 10 \
+	    mode transport reqid 43 $algo sel src $srcip/128 dst $dstip/128 \
+	    encap espinudp 4500 4500 0.0.0.0 offload dev $dev dir out
+
+	if [ $ret -ne 0 ]; then
+		end_test "FAIL: ipsec_offload_udp6 can't create fallback SA"
+		return 1
+	fi
+
+	if ! kci_ipsec_offload_udp6_capture "$dev" "$srcip" "$dstip" \
+	     "0x0000000a"; then
+		check_err 1
+		end_test "FAIL: ipsec_offload_udp6 bad fallback UDP/ESP packet"
+	fi
+
+	ip -6 x s flush
+	ip -6 x p flush
+
+	! "$esp6_offload_probed_default" && lsmod | grep -q esp6_offload && rmmod esp6_offload
+	echo 0 > /sys/bus/netdevsim/del_device
+	$probed && rmmod netdevsim
+
+	if [ $ret -ne 0 ]; then
+		end_test "FAIL: ipsec_offload_udp6"
+		return 1
+	fi
+	end_test "PASS: ipsec_offload_udp6"
+}
+
 kci_test_gretap()
 {
 	DEV_NS=gretap00
-- 
2.43.0

