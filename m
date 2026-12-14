Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257624;
	b=UKPjgRYkVx7ZoLsVRnKcQcp4lBU7MU9wQNPIMlVbCqSpbEOjBBxe0zQM8GKAo9AaCm65
	 HbGWcj1gWE5ecA3OFewsAWt3R0XSAdxqiBH/rGXVRu/kL7hKwwsWkKU4EeaZDQj5cJWHy
	 pPDezycD/J7WsQ6X+x0EKacoE7cfAeP0+4Va7UtruM+9qz/Pzo51HH++VWVd+xCdBrR4o
	 CUF698QwHqlqnUdX6dnM6rPysg/MuBG7IHQW6nMQyciCp8Cq0ijotFAlH1TlyNeEQdP7q
	 HviI57FmZnM1ElUpDAh6ckNY+iPIGvxoHa23S/wI0A/DDGq6CKKXEd5ISS1Rv3ykK7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nsk6ihdnGkIfsRdciEIxD9Dh1LwJEAtTqQvGzzH5TjI=;
	b=449dSeA4w1xzmekhUvb+HOX/W0kByBHUG1O3Y9Gic/F4ktsBbVyuT4iQe64V5qHFJwzK
	 rUihLlaz2HbOOPjdW6rVUwFf8XtR9WaDCJYmVQwUDC4s992/gYyTKvXVzbtN07rw2Cg+V
	 GtJHLa3PwxX1/oU4XwmTqWUTN0SclkB/GOrQU6E5YZHBDAbK2AM7OKgvn7Rco89fJYFXQ
	 jy7ATVU0VuyB8Er0eemFmxKg99Qmoew6raZE9nbEC1JgAkS6G3s7zdoe9LwEyGPqEIWvJ
	 xwUqv/xcekuteXo7O3vvLvUDh4jF1BpXbL5r3B2qdC4mXADQEm3afSWdMc1MY3lVWEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQBjbyTC;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE972606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE972606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQBjbyTC
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso6334953eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257622; x=1797862422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsk6ihdnGkIfsRdciEIxD9Dh1LwJEAtTqQvGzzH5TjI=;
        b=CQBjbyTCeF7tKsfQYYQlyVmiQ9WuzfrsSbelLnIVxYBkeKsZ4WdtIvYGNzH/HM0aDt
         M40T7wE1YWr0vGVbIREUDF2Xm60QAFNsYnxWnsmlP+CE/GNYVlvI/BlwMhNQ74mnqbRr
         6+EUgpWOsl/LffHUcM2o32UX+WwUet8Vswi3xkVwo/tGn8GL6h9dXRAnqz2Zjtqy7RQB
         RSWhOvRkDN1TRdUXkK6nXFl9u2a3rIZRmdepLcNtM9BkS+SBCQsJGFqxNRIVn5N+D58w
         noAx2Q127PKUPDWblsUVXAPbY7qMB4X2KvWjRu8y6fdOszAugSuxwhGAs7NPimyk2qaD
         Guag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257622; x=1797862422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsk6ihdnGkIfsRdciEIxD9Dh1LwJEAtTqQvGzzH5TjI=;
        b=egu4lWzUwAsc90ov38gTWnibZ89rbFGZq1vJnSAk0YgViBVqCbzPcUJhFl1oTRjtRU
         x4VIF4uOYB31K4V7/On1YT6uDkDpNok1VfPVCIZf3+VoV9eYdtYzGnWyK2BR2SRtzOy3
         wrJ1lKgUUQeJD33nI+s8fcwpyilVPuf1nn0T557oB60qwLtSj/9Zd3yMvXyTvaF2nQ8X
         1NAFJK++uTv7Jf7kUxigmqwCo2eWHmuva9U/6gAgu7YvTpk/0M3ltBPJRHY1dtzmbABi
         GEWeW3wKVi/5WrmhhWRq06mKSN+eAMMQrcx+gHLwFPKsgcYlngG4r1d2knuO3zn2XnWD
         oyjA==
X-Forwarded-Encrypted: i=1; AL+hErFQ5NS5rWcrWRPN37sgdhDJzNPbGT89iXX09/oPuajr+dOhzZ+uwQTIQcJKTXoApLe2TIO1ZXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFzcDTt3r8qAwcLoGZr+a8LF9+jzkVKPKMIy9Ra9xTz8CuANDv
	aXFtizLHXbmQuBMjSHf5EUMVI7JNZac8Xqtlz6/yqstp9x7S9u/t9O33
X-Gm-Gg: AZFdTZcuNIRFyvHyD10m2UQiTZ3a3SmoFLpTOnhyLWwO4/7WmCZy138Q7VS18XeO74u
	5PvgOG/XbB1FxEwAIHiulH+I9115wcgeHqahdtza3Lou+F9ksKWTJjGGiOZ1sNcOwvtfJcl+mY8
	qhYJ/CIdlc3z31u4w56L5iXQnjKpcA6Sw7nh9Vi4x59dBbN0hszXj+dT6s7tQ6sa3tIZzteWLt1
	8A7FH/fV7DZdmkGaBV+OCOlipQVYZNsWpRo7kL1ivEIQVB952rX0SdljFdGABWtsX+FbfJMuCJ7
	7BL9cwDIyDw/9YTLT4rjAVg8LaOWhItcpvHQbVlGpMe4jsniuNuQwDndJUmeV1yfJLWeLLB77+h
	NFi3am2wEVEiRFGHEsBH1wHecwLTYEIorEbZ6LOqH2trZ9mMhYSR845ilufrhFVUZCcSPmyOIMY
	jdv4ELVGE/s2T81ZGWk2iw1bIoK8Q+7QgM3TPtIQu0l92cqiyTAq7EBmM5VJFZ8xKUeU0iTbKHH
	nww0TxMd+e1RsDNWiCkyHFDGQOQClyK352vg/LQa5cflXDXxVUIViNuGjHk0v1C+2QqrPdADee6
	FYihcKD+pfxCXx7lr3h0i0qTfr70S8u5G7VaG9az14oQI6q/gjYk42GjkqIBnNXsryGPlMtYyUS
	9Hm5I/uHgA3gOZgs=
X-Received: by 2002:a05:7301:5f16:b0:389:a95f:28ed with SMTP id 5a478bee46e88-389f6393dbdmr9049978eec.11.1797257621881;
        Mon, 14 Dec 2026 06:13:41 -0800 (PST)
Received: from mariano-dell.taild6b28d.ts.net ([2803:9810:8266:bb08:e3fb:17cb:cda0:56fa])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62212396esm23808815c88.5.2026.12.14.06.13.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:13:41 -0800 (PST)
Sender: Mariano Baragiola <mariano.ignacio.baragiola@gmail.com>
From: Mariano Baragiola <mbaragiola@linux.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: [PATCH net-next v4] selftests: net: hsr: reject duplicate ping replies
Date: Mon, 14 Dec 2026 11:13:36 -0300
Message-ID: <20261214141336.2299286-1-mbaragiola@linux.com>
X-Mailer: git-send-email 2.52.1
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

The output normalizer in do_ping_long() discards ping's duplicate
counter. A summary with ten replies, one or more duplicates, and no
loss can therefore pass even though the test says that it rejects
duplicates.

The netdev CI debug jobs exposed this as a real HSR failure. A local
debug-kernel run based on the same CI configuration failed 9 of 30
full hsr_ping.sh runs. Each failure received ten replies plus one
duplicate. The failures covered HSRv0 and HSRv1, VLAN and non-VLAN,
and IPv4 and IPv6. Before each failed ping, all three node tables held
both expected remote nodes and no zero address. Waiting longer for the
node tables would not prevent these duplicates.

A separate netem reproducer can test the parser without changing the
kernel. Duplicate replies make the unpatched helper return success:

  ip netns add a; ip netns add b
  trap 'ip netns del a; ip netns del b' EXIT
  ip link add va netns a type veth peer name vb netns b
  ip -n a addr add 192.0.2.1/24 dev va
  ip -n b addr add 192.0.2.2/24 dev vb
  ip -n a link set va up; ip -n b link set vb up
  ip netns exec b tc qdisc add dev vb root netem duplicate 100%
  cd tools/testing/selftests/net/hsr; source ./hsr_common.sh
  do_ping_long a 192.0.2.2

Reject a positive duplicate counter for both iputils and BusyBox
formats. Keep the existing normalizer for other ping summary
differences, and include one more field so an explicit zero duplicate
count remains valid.

The netem duplicate case failed as expected after the change. Clean
iputils and BusyBox runs passed. Eighteen format fixtures passed.
hsr_ping.sh, prp_ping.sh, and hsr_redbox.sh passed against the host
kernel; hsr_prp_redbox.sh skipped because that kernel lacks PRP
RedBox interlink support.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Mariano Baragiola <mbaragiola@linux.com>
---
Changes in v4:
- Drop the proposed node-table readiness patch. Local debug-kernel
  reproduction showed complete tables before all nine failures.
- Add the 30-run debug-kernel result to the commit message.
- Keep the parser change identical to v3.

v3: https://lore.kernel.org/netdev/20261210101706.2637760-1-mbaragiola@linux.com/

 tools/testing/selftests/net/hsr/hsr_common.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/hsr/hsr_common.sh b/tools/testing/selftests/net/hsr/hsr_common.sh
index 1dc882ac1c7..dcffc40b43d 100644
--- a/tools/testing/selftests/net/hsr/hsr_common.sh
+++ b/tools/testing/selftests/net/hsr/hsr_common.sh
@@ -37,6 +37,7 @@ do_ping_long()
 	local netns="$1"
 	local connect_addr="$2"
 	local ping_args="-q -c 10 -i 0.1"
+	local dup_re='[[:space:],][+]?0*[1-9][0-9]*[[:space:]]+duplicates?,'
 
 	if is_v6 "${connect_addr}"; then
 		$ipv6 || return 0
@@ -50,9 +51,10 @@ do_ping_long()
 		return 1
 	fi
 
-	VAL="$(echo $OUT | cut -d' ' -f1-8)"
+	VAL="$(echo $OUT | cut -d' ' -f1-9)"
 	SED_VAL="$(echo ${VAL} | sed -r -e 's/([0-9]{2}).*([0-9]{2}).*[[:space:]]([0-9]+%).*/\1 transmitted \2 received \3 loss/')"
-	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ]
+	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ] ||
+	   [[ "${OUT}" =~ ${dup_re} ]]
 	then
 		echo "$netns -> $connect_addr ping TEST [ FAIL ]"
 		echo "Expect to send and receive 10 packets and no duplicates."
