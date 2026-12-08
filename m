Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701138;
	b=3PxbxDvhR5dq5n5BjoX07aTf1bbOJcYzrAT0loN8IEdEwtRtrBWwoGVvoBTIlGQ/nTZv
	 4suO3mvB9oGshkuoFa3VTZ1LFYYdAPJNIvAbKwccQGZnFb9BSUGU1a1DqRX2hwy6QKRbx
	 dpPvuWpwOQkM1t1+G+3ulCBacp3whLA3H8Ujhisnm6K8Ywk51Pn3xfOK5T1Z9moXegabN
	 97aoJFbiKKddso/fSZlbEvrW4EF8TPfeQga/coqeb8H2s15ndpFrjF1SdEUcJPnil7H8G
	 4fSso73OuqJGEm5kAJZcYPZ6PZXa+OFq2AYBJEI5l65h7Fi+Qm1zNj6Gd2LM1qr4D0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=MqPLp8bLRytPVLIGn632h6QzyX3Ah1o4/K+s12iRF3k=;
	b=YMwSZzLkkDEZS5UJbVGfnYe3dGSaILlaxQOQ+6vOl8atL/Zn+l3JbsQTtfi85DwraGbd
	 Z2NW6kex/eBKZQOWuKesVelaLW/ijzhNdeo+9Zr3PPcgDVFq0qwtL++9ssF05ShgjGXXb
	 rqhG1/bIXjarFtTjEkGqO0TKIOTO1dKmZ49xRs6Y5glnD5J34pD4jvIgylvMXs3tewCfI
	 +XNmxCJOqEItTJ1576ziY4dJXfVYtLZfD4uuZ/2O0UCJiZ6z5LCEFSCwSQFuvJj0Fdrgf
	 MLbUj5NrUAdEj0/OxckDJEFAFXmNkAptnoAMcC2y53o1wUxWd6oBT6uiBVoOH65pITw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QewvCeI8;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFBF606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 03:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCFBF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QewvCeI8
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso5066279a12.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 19:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701136; x=1797305936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MqPLp8bLRytPVLIGn632h6QzyX3Ah1o4/K+s12iRF3k=;
        b=QewvCeI8GcRY+svlnyNB5gmuEfX8xwajHRz+PCNzpQRTrBAXS+x0q6ngupzGd+zgwZ
         uBS+oozIqnB89lIz++2HK4fhTl6y65dg+mMzqyHae/aDAJ8pXkupkmAENbu7FikPAnUX
         /DTz39TGTge8/fRfp9HZYRQDLGXU9ombqiHuuaO1B/yQxpoKjvGYisDHLpRhzlDy+G/K
         2Mw2atA5tYg8+xZ+c/Rekg2w8cW9IhGX5MAJJDF7uxRGYxyHB6YiF/wiyIl5ZXvf4PUs
         6IqwSF7hFA9yXyrKGrGNLs5LG1jZYq0/q1fr6C1APDC9Px3OPZbBu5ZlxiXSYXEQ88Xu
         eSrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701136; x=1797305936;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MqPLp8bLRytPVLIGn632h6QzyX3Ah1o4/K+s12iRF3k=;
        b=09357qQgLWzP+pYTr3HP6DK9o/ioxT17Oh1Jpdtz1sJdA8j04Nmb18TvHJDASOY/dB
         D65zEhod15lMu0Enh13FTjuWaaxHK1IecT9sdrHiRwcCkYOkzev9Cw4v5Vgv4sUt2vz6
         VXcFmso3ixm9FQqUhTgKWMCltqc9MJNmWFmwNXwb+bVNBot7jIvSwjzCjPZDKN3CjjKP
         SRuBWBMJqtn+RrjFQFPJ4RhsoCMi3htJWkGbwVqLh+LrV9l83m5WxuwPXrID5fuHreMq
         6CBhXeRPiAt06sfBAQWmlE1d8MW7pnkJd1s7e5AW3773RXhxFK7X8ST5X/c5OT4tcqPa
         yxBQ==
X-Gm-Message-State: AB4q+uFeE/TL5CcZlKtjP9lBi/KPW1mZWTgk3E0CcsoXGEonYcUrmZVG
	W0WAjPegqUni9PbWnBdUIiy85ELZn6OP8FdC7YPqp/tAtT9MrfyYH8VaTc57mgGCOUQ=
X-Gm-Gg: AZFdTZcdqkp3YD0aED5+8+pvlId00Jq1hj53oOST8tNK6HUjRF0AQgzJYuzFsZkd6jY
	zFGe3wRQw/jpcJjoT2AsugyNTnBqB73yCH54YCrmAdPAr/WKMxq/dssxO7hzhEX+LEQ+UZIoq+z
	C+P19U1nX2p1IS9D8n0S1mSASvJb9i3fkcxWbOnkFxl5a7VUmNaB/XOSayJVN+BETepF0be16B6
	Lu5sZEKU2RHavvAXwaFF3jO+jv/a46p4QqJSPPA+fKThcbERqLMAwVGsILT1MJZz+iWoz2Zlk47
	5nG3UtaQRyWuO+nHb2FM5B8whriKcW82/s13pV0oBnWoHSS/li7tXJLEf6naFvbJAY6FukIbhLa
	cwNlCaMa46hQdJ3tTM3vc5Rlt/ZCmbrl3OCILFwAompFbKs/2Ngl6HMKP8Zcy7n7ORa33VFKAjM
	I0DGQ/vAMdjLfBui50iYfE9nA9t1hKJL8qkN0vS8zM/pp/K1HiwxeG/YxRgB/FNO2ImFMRlFSa3
	DwxAvewCDJzXS27+SNOXGlc9DcGDhZ8LlmcrJsst7tbchrVlYZBdRmDEtTrjj7XJvj0swLkXgg4
	Uokdypi90VfmRUJ49qhrIOkuB5AsBLXMwX0UfJJMdXR25HvVm97W9yZVXi/xK+vm6YUsX8rLDw=
	=
X-Received: by 2002:a05:6402:2105:b0:6bc:a904:b397 with SMTP id 4fb4d7f45d1cf-6bcc061200amr6994914a12.1.1796701136050;
        Mon, 07 Dec 2026 19:38:56 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b381f73sm483469066b.22.2026.12.07.19.38.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:38:55 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Florian Westphal <fw@strlen.de>,
	William Tu <u9012063@gmail.com>,
	Meenakshi Vohra <mvohra@vmware.com>,
	Matthias May <matthias.may@westermo.com>,
	Mazin Al Haddad <mazin@getstate.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v9 5/5] selftests: net: extend l2_tos_ttl_inherit to cover ERSPAN and keyed ip6gretap
Date: Tue,  8 Dec 2026 06:38:24 +0300
Message-ID: <20261208033824.215908-6-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208033824.215908-1-littlesmilingcloud@gmail.com>
References: <20261208033824.215908-1-littlesmilingcloud@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exercise ip6gretap with a key and both ERSPAN header versions over
IPv4 and IPv6. Send IPv4 and IPv6 Echo Requests directly over each
tunnel and through a VLAN device on top. Use TTL 33 and DS field 0xb8
so the inherited outer fields and the expected ERSPAN COS of 5 are
distinguishable from their defaults. For IPv4 ERSPAN, configure a
different outer TOS (0x20) and check the COS of the mirrored frame.

Build the capture filter from the headers present in each test case.
Bound the wait for an Echo Request or ARP request and check COS and
outer header inheritance independently on the same captured packet.

The existing 72 cases passed on the tested base (3a3cf3118f1f) and
with v8. On that base the new cases reported two inheritance failures
on keyed ip6gretap, four inheritance failures on ip6erspan, and four
COS failures for each outer family when the inner family differed. All
28 new checks passed with v8. On net-next d61ae230f2f0, the
base passed 86/100 and the full v9 series passed 100/100.

Link: https://lore.kernel.org/netdev/10c07f01-a7dc-452b-be1c-025a8ba28936@westermo.com/
Signed-off-by: Anton Danilov <littlesmilingcloud@gmail.com>
---
 .../selftests/net/l2_tos_ttl_inherit.sh       | 438 ++++++++++--------
 1 file changed, 234 insertions(+), 204 deletions(-)

diff --git a/tools/testing/selftests/net/l2_tos_ttl_inherit.sh b/tools/testing/selftests/net/l2_tos_ttl_inherit.sh
index f11756e7df2f..64afc9153115 100755
--- a/tools/testing/selftests/net/l2_tos_ttl_inherit.sh
+++ b/tools/testing/selftests/net/l2_tos_ttl_inherit.sh
@@ -5,8 +5,8 @@
 #
 # This script evaluates ip tunnels that are capable of carrying L2 traffic
 # if they inherit or set the inheritable fields.
-# Namely these tunnels are: 'gretap', 'vxlan' and 'geneve'.
-# Checked inheritable fields are: TOS and TTL.
+# The tunnel types are gretap, vxlan, geneve and erspan.
+# Check outer TOS and TTL, and the COS in the ERSPAN header.
 # The outer tunnel protocol of 'IPv4' or 'IPv6' is verified-
 # As payload frames of type 'IPv4', 'IPv6' and 'other'(ARP) are verified.
 # In addition this script also checks if forcing a specific field in the
@@ -27,9 +27,12 @@ fi
 expected_tos="0x00"
 expected_ttl="0"
 failed=false
+tested=false
+ping_pid=""
 
-readonly NS0=$(mktemp -u ns0-XXXXXXXX)
-readonly NS1=$(mktemp -u ns1-XXXXXXXX)
+NS0=$(mktemp -u ns0-XXXXXXXX)
+NS1=$(mktemp -u ns1-XXXXXXXX)
+readonly NS0 NS1
 
 RUN_NS0="ip netns exec ${NS0}"
 
@@ -61,6 +64,14 @@ get_field() {
 	done
 	echo "0"
 }
+add_tunnel()
+{
+	local ns=$1 dev=$2 kind=$3 src=$4 dst=$5
+	shift 5
+	[ "$kind" = geneve ] || set -- "$@" local "$src"
+	LC_ALL=C ip -n "$ns" link add "$dev" type "$kind" remote "$dst" "$@"
+}
+
 setup() {
 	local type="$1"
 	local outer="$2"
@@ -70,32 +81,38 @@ setup() {
 	local test_tos="0x00"
 	local test_ttl="0"
 
-	# We don't want a test-tos of 0x00,
-	# because this is the value that we get when no tos is set.
-	expected_tos="$(get_random_tos)"
-	while [ "$expected_tos" = "0x00" ]; do
+	case "$type" in
+	gre|vxlan|geneve)
+		# Use a non-default TOS and TTL to distinguish inheritance.
 		expected_tos="$(get_random_tos)"
-	done
-	if [ "$tos_ttl" = "random" ]; then
-		test_tos="$expected_tos"
-		tos="fixed $test_tos"
-	elif [ "$tos_ttl" = "inherit" ]; then
-		test_tos="$tos_ttl"
-		tos="inherit $expected_tos"
-	fi
-
-	# We don't want a test-ttl of 64 or 0,
-	# because 64 is when no ttl is set and 0 is not a valid ttl.
-	expected_ttl="$(get_random_ttl)"
-	while [ "$expected_ttl" = "64" ] || [ "$expected_ttl" = "0" ]; do
+		while [ "$expected_tos" = "0x00" ]; do
+			expected_tos="$(get_random_tos)"
+		done
 		expected_ttl="$(get_random_ttl)"
-	done
-
-	if [ "$tos_ttl" = "random" ]; then
-		test_ttl="$expected_ttl"
-		ttl="fixed $test_ttl"
-	elif [ "$tos_ttl" = "inherit" ]; then
-		test_ttl="$tos_ttl"
+		while [ "$expected_ttl" = 64 ] || [ "$expected_ttl" = 0 ]; do
+			expected_ttl="$(get_random_ttl)"
+		done
+		;;
+	*)
+		expected_tos=0xb8	# EF gives ERSPAN COS 5
+		expected_ttl=33
+		;;
+	esac
+	if [ "$tos_ttl" = "inherit" ]; then
+		test_tos=inherit
+		test_ttl=inherit
+	else
+		test_tos=$expected_tos
+		test_ttl=$expected_ttl
+	fi
+	if [ "$tos_ttl" = "cos" ]; then
+		# The COS must follow the inner DS field even with fixed outer TOS.
+		test_tos=0x20
+		test_ttl=64
+	fi
+	local tos="fixed $test_tos" ttl="fixed $test_ttl"
+	if [ "$tos_ttl" = "inherit" ]; then
+		tos="inherit $expected_tos"
 		ttl="inherit $expected_ttl"
 	fi
 	printf "│%7s │%6s │%6s │%13s │%13s │%6s │" \
@@ -104,6 +121,7 @@ setup() {
 	# Create netns NS0 and NS1 and connect them with a veth pair
 	ip netns add "${NS0}"
 	ip netns add "${NS1}"
+	ERR=1
 	ip link add name veth0 netns "${NS0}" type veth \
 		peer name veth1 netns "${NS1}"
 	ip -netns "${NS0}" link set dev veth0 up
@@ -111,53 +129,57 @@ setup() {
 	ip -netns "${NS0}" address flush dev veth0
 	ip -netns "${NS1}" address flush dev veth1
 
-	local local_addr1=""
-	local local_addr2=""
-	if [ "$type" = "gre" ] || [ "$type" = "vxlan" ]; then
-		if [ "$outer" = "4" ]; then
-			local_addr1="local 198.18.0.1"
-			local_addr2="local 198.18.0.2"
-		elif [ "$outer" = "6" ]; then
-			local_addr1="local fdd1:ced0:5d88:3fce::1"
-			local_addr2="local fdd1:ced0:5d88:3fce::2"
-		fi
-	fi
-	local vxlan=""
-	if [ "$type" = "vxlan" ]; then
-		vxlan="vni 100 dstport 4789"
-	fi
-	local geneve=""
-	if [ "$type" = "geneve" ]; then
-		geneve="vni 100"
+	local addr1 addr2 kind error
+	if [ "$outer" = 4 ]; then
+		addr1=198.18.0.1
+		addr2=198.18.0.2
+		ip -n "$NS0" addr add "$addr1/24" dev veth0
+		ip -n "$NS1" addr add "$addr2/24" dev veth1
+	else
+		addr1=fdd1:ced0:5d88:3fce::1
+		addr2=fdd1:ced0:5d88:3fce::2
+		ip -n "$NS0" addr add "$addr1/64" dev veth0 nodad
+		ip -n "$NS1" addr add "$addr2/64" dev veth1 nodad
 	fi
-	# Create tunnel and assign outer IPv4/IPv6 addresses
-	if [ "$outer" = "4" ]; then
-		if [ "$type" = "gre" ]; then
-			type="gretap"
+	set -- tos "$test_tos" ttl "$test_ttl"
+	case "$type" in
+	gre|gre-key)
+		kind=gretap
+		[ "$outer" = 4 ] || kind=ip6gretap
+		[ "$type" = gre ] || set -- "$@" key 1 encaplimit none
+		;;
+	erspan1|erspan2)
+		kind=erspan
+		if [ "$type" = erspan1 ]; then
+			set -- "$@" seq key 1 erspan_ver 1 erspan 1
+		else
+			set -- "$@" seq key 1 erspan_ver 2 erspan_dir ingress erspan_hwid 1
 		fi
-		ip -netns "${NS0}" address add 198.18.0.1/24 dev veth0
-		ip -netns "${NS1}" address add 198.18.0.2/24 dev veth1
-		ip -netns "${NS0}" link add name tep0 type $type $local_addr1 \
-			remote 198.18.0.2 tos $test_tos ttl $test_ttl         \
-			$vxlan $geneve
-		ip -netns "${NS1}" link add name tep1 type $type $local_addr2 \
-			remote 198.18.0.1 tos $test_tos ttl $test_ttl         \
-			$vxlan $geneve
-	elif [ "$outer" = "6" ]; then
-		if [ "$type" = "gre" ]; then
-			type="ip6gretap"
+		if [ "$outer" = 6 ]; then
+			kind=ip6erspan
+			set -- "$@" encaplimit none
 		fi
-		ip -netns "${NS0}" address add fdd1:ced0:5d88:3fce::1/64 \
-			dev veth0 nodad
-		ip -netns "${NS1}" address add fdd1:ced0:5d88:3fce::2/64 \
-			dev veth1 nodad
-		ip -netns "${NS0}" link add name tep0 type $type $local_addr1 \
-			remote fdd1:ced0:5d88:3fce::2 tos $test_tos           \
-			ttl $test_ttl $vxlan $geneve
-		ip -netns "${NS1}" link add name tep1 type $type $local_addr2 \
-			remote fdd1:ced0:5d88:3fce::1 tos $test_tos           \
-			ttl $test_ttl $vxlan $geneve
+		;;
+	vxlan) kind=vxlan; set -- "$@" vni 100 dstport 4789 ;;
+	geneve) kind=geneve; set -- "$@" vni 100 ;;
+	esac
+
+	if ! error=$(add_tunnel "$NS0" tep0 "$kind" "$addr1" "$addr2" "$@" 2>&1); then
+		case "$type" in
+		gre-key|erspan1|erspan2)
+			case "$error" in
+			*"not supported"*|*"Unknown device type"*|*"is unknown"*)
+				skip_variant=true
+				printf '   SKIP │ %s\n' "$error"
+				return
+				;;
+			esac
+			;;
+		esac
+		echo "$error" >&2
+		exit 1
 	fi
+	add_tunnel "$NS1" tep1 "$kind" "$addr2" "$addr1" "$@"
 
 	# Bring L2-tunnel link up and create VLAN on top
 	ip -netns "${NS0}" link set tep0 up
@@ -189,6 +211,91 @@ setup() {
 		ip -netns "${NS1}" address add fdd4:96cf:4eae:443b::2/64 \
 			dev ${parent}1 nodad
 	fi
+	case "$type" in
+	gre-key|erspan1|erspan2)
+		local dst=198.19.0.2
+		[ "$inner" = 4 ] || dst=fdd4:96cf:4eae:443b::2
+		ip -n "$NS0" neigh replace "$dst" lladdr 00:00:5e:00:53:01 \
+			nud permanent dev "${parent}0"
+		;;
+	esac
+}
+
+# Offsets are relative to the outer IP header on the veth underlay.
+capture_filter()
+{
+	local outer=$1 inner=$2 vlan=$3 ip hlen proto_at proto l2 etype
+	if [ "$outer" = 4 ]; then
+		ip=ip hlen=20 proto_at=9
+	else
+		ip=ip6 hlen=40 proto_at=6
+	fi
+	case "$type" in
+	gre)
+		# The original IPv6 GRE cases have an eight-byte encap limit option.
+		if [ "$outer" = 6 ]; then
+			hlen=48
+			proto_at=40
+		fi
+		proto=47 l2=$((hlen + 4))
+		;;
+	gre-key) proto=47 l2=$((hlen + 8)) ;;
+	erspan1) proto=47 l2=$((hlen + 8 + 8)) ;;
+	erspan2) proto=47 l2=$((hlen + 8 + 12)) ;;
+	vxlan|geneve) proto=17 l2=$((hlen + 8 + 8)) ;;
+	esac
+	local filter="${ip}[$proto_at] = $proto"
+	case "$type" in
+	gre|gre-key) filter="$filter and ${ip}[$((hlen + 2)):2] = 0x6558" ;;
+	erspan1) filter="$filter and ${ip}[$((hlen + 2)):2] = 0x88be" ;;
+	erspan2) filter="$filter and ${ip}[$((hlen + 2)):2] = 0x22eb" ;;
+	esac
+	etype=$((l2 + 12))
+	if $vlan; then
+		filter="$filter and ${ip}[$etype:2] = 0x8100"
+		etype=$((etype + 4))
+	fi
+	local nh=$((etype + 2))
+	case "$inner" in
+	4)
+		echo "$filter and ${ip}[$etype:2] = 0x0800 and
+		      ${ip}[$((nh + 9))] = 1 and ${ip}[$((nh + 20))] = 8"
+		;;
+	6)
+		echo "$filter and ${ip}[$etype:2] = 0x86dd and
+		      ${ip}[$((nh + 6))] = 58 and ${ip}[$((nh + 40))] = 128"
+		;;
+	other)
+		echo "$filter and ${ip}[$etype:2] = 0x0806 and
+		      ${ip}[$((nh + 6)):2] = 1"
+		;;
+	esac
+}
+
+# Query the same captured request even when its COS differs from the expected one.
+check_cos()
+{
+	local outer=$1 ip=ip offset=30 cos match
+	if [ "$outer" = 6 ]; then
+		ip=ip6
+		offset=50
+	fi
+	# Outer IP (20 or 40), GRE with sequence (8), third ERSPAN byte.
+	# Try the expected value first; decode other values for the failure message.
+	for cos in 5 0 1 2 3 4 6 7; do
+		match=$(tcpdump -nr "$pcap" "${ip}[$offset] >> 5 = $cos" 2>/dev/null)
+		if [ -n "$match" ]; then
+			if [ "$cos" = 5 ]; then
+				echo "  COS 5 OK"
+			else
+				echo "  COS FAIL: expected 5, got $cos"
+				failed=true
+			fi
+			return
+		fi
+	done
+	echo "  COS FAIL: missing ERSPAN header"
+	failed=true
 }
 
 verify() {
@@ -197,7 +304,7 @@ verify() {
 	local tos_ttl="$3"
 	local vlan="$4"
 
-	local ping_pid out captured_tos captured_ttl result
+	local out captured_tos captured_ttl result
 
 	local ping_dst
 	if [ "$inner" = "4" ]; then
@@ -207,143 +314,34 @@ verify() {
 	elif [ "$inner" = "other" ]; then
 		ping_dst="198.19.0.3" # Generates ARPs which are not IPv4/IPv6
 	fi
-	if [ "$tos_ttl" = "inherit" ]; then
+	if [ "$tos_ttl" != "random" ]; then
 		${RUN_NS0} ping -i 0.1 $ping_dst -Q "$expected_tos"          \
 			 -t "$expected_ttl" 2>/dev/null 1>&2 & ping_pid="$!"
 	else
 		${RUN_NS0} ping -i 0.1 $ping_dst 2>/dev/null 1>&2 & ping_pid="$!"
 	fi
-	local tunnel_type_offset tunnel_type_proto req_proto_offset req_offset
-	if [ "$type" = "gre" ]; then
-		tunnel_type_proto="0x2f"
-	elif [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
-		tunnel_type_proto="0x11"
+	tested=true
+	local captured=true filter
+	filter=$(capture_filter "$outer" "$inner" "$vlan")
+	timeout 5 ip netns exec "$NS0" tcpdump --immediate-mode -p -c 1 -n -i veth0 \
+		-w - "$filter" > "$pcap" 2>/dev/null || captured=false
+	kill "$ping_pid" 2>/dev/null || true
+	wait "$ping_pid" 2>/dev/null || true
+	ping_pid=""
+	if ! $captured; then
+		echo "   FAIL │ no matching capture"
+		failed=true
+		return
 	fi
-	if [ "$outer" = "4" ]; then
-		tunnel_type_offset="9"
-		if [ "$inner" = "4" ]; then
-			req_proto_offset="47"
-			req_offset="58"
-			if [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
-				req_proto_offset="$((req_proto_offset + 12))"
-				req_offset="$((req_offset + 12))"
-			fi
-			if $vlan; then
-				req_proto_offset="$((req_proto_offset + 4))"
-				req_offset="$((req_offset + 4))"
-			fi
-			out="$(${RUN_NS0} tcpdump --immediate-mode -p -c 1 -v \
-				-i veth0 -n                                   \
-				ip[$tunnel_type_offset] = $tunnel_type_proto and \
-				ip[$req_proto_offset] = 0x01 and              \
-				ip[$req_offset] = 0x08 2>/dev/null            \
-				| head -n 1)"
-		elif [ "$inner" = "6" ]; then
-			req_proto_offset="44"
-			req_offset="78"
-			if [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
-				req_proto_offset="$((req_proto_offset + 12))"
-				req_offset="$((req_offset + 12))"
-			fi
-			if $vlan; then
-				req_proto_offset="$((req_proto_offset + 4))"
-				req_offset="$((req_offset + 4))"
-			fi
-			out="$(${RUN_NS0} tcpdump --immediate-mode -p -c 1 -v \
-				-i veth0 -n                                   \
-				ip[$tunnel_type_offset] = $tunnel_type_proto and \
-				ip[$req_proto_offset] = 0x3a and              \
-				ip[$req_offset] = 0x80 2>/dev/null            \
-				| head -n 1)"
-		elif [ "$inner" = "other" ]; then
-			req_proto_offset="36"
-			req_offset="45"
-			if [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
-				req_proto_offset="$((req_proto_offset + 12))"
-				req_offset="$((req_offset + 12))"
-			fi
-			if $vlan; then
-				req_proto_offset="$((req_proto_offset + 4))"
-				req_offset="$((req_offset + 4))"
-			fi
-			if [ "$tos_ttl" = "inherit" ]; then
-				expected_tos="0x00"
-				expected_ttl="64"
-			fi
-			out="$(${RUN_NS0} tcpdump --immediate-mode -p -c 1 -v \
-				-i veth0 -n                                   \
-				ip[$tunnel_type_offset] = $tunnel_type_proto and \
-				ip[$req_proto_offset] = 0x08 and              \
-				ip[$((req_proto_offset + 1))] = 0x06 and      \
-				ip[$req_offset] = 0x01 2>/dev/null            \
-				| head -n 1)"
-		fi
-	elif [ "$outer" = "6" ]; then
-		if [ "$type" = "gre" ]; then
-			tunnel_type_offset="40"
-		elif [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
-			tunnel_type_offset="6"
-		fi
-		if [ "$inner" = "4" ]; then
-			local req_proto_offset="75"
-			local req_offset="86"
-			if [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
-				req_proto_offset="$((req_proto_offset + 4))"
-				req_offset="$((req_offset + 4))"
-			fi
-			if $vlan; then
-				req_proto_offset="$((req_proto_offset + 4))"
-				req_offset="$((req_offset + 4))"
-			fi
-			out="$(${RUN_NS0} tcpdump --immediate-mode -p -c 1 -v \
-				-i veth0 -n                                   \
-				ip6[$tunnel_type_offset] = $tunnel_type_proto and \
-				ip6[$req_proto_offset] = 0x01 and             \
-				ip6[$req_offset] = 0x08 2>/dev/null           \
-				| head -n 1)"
-		elif [ "$inner" = "6" ]; then
-			local req_proto_offset="72"
-			local req_offset="106"
-			if [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
-				req_proto_offset="$((req_proto_offset + 4))"
-				req_offset="$((req_offset + 4))"
-			fi
-			if $vlan; then
-				req_proto_offset="$((req_proto_offset + 4))"
-				req_offset="$((req_offset + 4))"
-			fi
-			out="$(${RUN_NS0} tcpdump --immediate-mode -p -c 1 -v \
-				-i veth0 -n                                   \
-				ip6[$tunnel_type_offset] = $tunnel_type_proto and \
-				ip6[$req_proto_offset] = 0x3a and             \
-				ip6[$req_offset] = 0x80 2>/dev/null           \
-				| head -n 1)"
-		elif [ "$inner" = "other" ]; then
-			local req_proto_offset="64"
-			local req_offset="73"
-			if [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
-				req_proto_offset="$((req_proto_offset + 4))"
-				req_offset="$((req_offset + 4))"
-			fi
-			if $vlan; then
-				req_proto_offset="$((req_proto_offset + 4))"
-				req_offset="$((req_offset + 4))"
-			fi
-			if [ "$tos_ttl" = "inherit" ]; then
-				expected_tos="0x00"
-				expected_ttl="64"
-			fi
-			out="$(${RUN_NS0} tcpdump --immediate-mode -p -c 1 -v \
-				-i veth0 -n                                   \
-				ip6[$tunnel_type_offset] = $tunnel_type_proto and \
-				ip6[$req_proto_offset] = 0x08 and             \
-				ip6[$((req_proto_offset + 1))] = 0x06 and     \
-				ip6[$req_offset] = 0x01 2>/dev/null           \
-				| head -n 1)"
-		fi
+	if [ "$tos_ttl" = cos ]; then
+		check_cos "$outer"
+		return
+	fi
+	out=$(tcpdump -n -v -r "$pcap" 2>/dev/null | head -n 1)
+	if [ "$inner" = other ] && [ "$tos_ttl" = inherit ]; then
+		expected_tos=0x00
+		expected_ttl=64
 	fi
-	kill -9 $ping_pid
-	wait $ping_pid 2>/dev/null || true
 	result="FAIL"
 	if [ "$outer" = "4" ]; then
 		captured_ttl="$(get_field "ttl" "$out")"
@@ -376,6 +374,9 @@ verify() {
 		fi
 		printf "│%71s│\n" " "
 	fi
+	case "$type" in
+	erspan1|erspan2) check_cos "$outer" ;;
+	esac
 }
 
 cleanup() {
@@ -391,7 +392,12 @@ exit_handler() {
 	# correct error code.
 	set +e
 
+	if [ -n "$ping_pid" ]; then
+		kill "$ping_pid" 2>/dev/null
+		wait "$ping_pid" 2>/dev/null
+	fi
 	cleanup
+	rm -f "$pcap"
 
 	exit $ERR
 }
@@ -405,13 +411,14 @@ interrupted() {
 }
 
 set -e
+pcap=$(mktemp)
 trap exit_handler EXIT
 trap interrupted INT
 
 printf "┌────────┬───────┬───────┬──────────────┬"
 printf "──────────────┬───────┬────────┐\n"
 for type in gre vxlan geneve; do
-	if ! $(modprobe "$type" 2>/dev/null); then
+	if ! modprobe "$type" 2>/dev/null; then
 		continue
 	fi
 	for outer in 4 6; do
@@ -434,6 +441,27 @@ for type in gre vxlan geneve; do
 		done
 	done
 done
+for type in gre-key erspan1 erspan2; do
+	for outer in 4 6; do
+		if [ "$type" = gre-key ] && [ "$outer" = 4 ]; then
+			continue
+		fi
+		tos_ttl=inherit
+		[ "$outer" = 6 ] || tos_ttl=cos
+		skip_variant=false
+		for inner in 4 6; do
+			for vlan in false true; do
+				setup "$type" "$outer" "$inner" "$tos_ttl" "$vlan"
+				if $skip_variant; then
+					cleanup
+					break 2
+				fi
+				verify "$outer" "$inner" "$tos_ttl" "$vlan"
+				cleanup
+			done
+		done
+	done
+done
 printf "└────────┴───────┴───────┴──────────────┴"
 printf "──────────────┴───────┴────────┘\n"
 
@@ -441,6 +469,8 @@ printf "──────────────┴───────┴─
 # Set ERR appropriately: it will be returned by the exit handler.
 if $failed; then
 	ERR=1
-else
+elif $tested; then
 	ERR=0
+else
+	ERR=4
 fi
-- 
2.47.3

