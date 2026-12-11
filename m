Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980760;
	b=rBnB2H6LJmTjij07tdhz0MRFmQLSmh+ofasVf7aOTbbHFvbmTA5LDUTC1JHQEy4EDEE8
	 6aS1rp6nfeczSRJ+FC6XEH96HhrzIzLwaLP9oQjHh2bGUQE3Q8to2xw8+dFAiGnWoqGfP
	 PrrLGfPGJWWAjlvwhw1GseccuDXCX2Tq7DKrIhkHm7I1WBxDdshxtFsAKbvPLZuAITjS1
	 hnUnR9OeCJETnUhdvYVq1vS1uTZURqxjfHhZSkFET5kxK4MUMeimwfFFA+jtSt5jQgXi9
	 erlcLqMH9QouRuYlqK3Xrju+139UPid0N6CBMJGYhk9BApHiRtA8T4dM1fiXVhkkwhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eOLmWpen/6OMKJPh7tNnKxtszHY9Fn4h8gwBkRmTytM=;
	b=3+9Thb8lYlDDFepfseesY0q6UeK/mnPbHGl5b++tS1+Q1gZCN3DsTQoeUEcFYvUUr+bK
	 XoKkEUop3O0jA38IK/jA4aq8kUBObfADyOrdwARuZG79hORhE7JmROgnGbg+/3ZoQbdge
	 nnSpDvujDty87HyddqICatWkYCkwbvObV7KFw8z36ntt5drcy8LXqB4OFtl35Q0N1iYDz
	 wyblV4z76mL6haMjXxhibojy8XVeEMu4zhJo6AUzhX6vc6HcHg/XRIUQD0zmhKykbRpRe
	 4HTJY0sTd7S8OF4YIB9aXDzZWBMV9jW0S2tzP3UzJaBmZP0s4u2VISKYMCT0x7CXdEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKk+uiHI;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD90606A6A8
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD90606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKk+uiHI
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so735460a12.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980759; x=1797585559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eOLmWpen/6OMKJPh7tNnKxtszHY9Fn4h8gwBkRmTytM=;
        b=fKk+uiHIWslst3xqJttPraKcKRx2FQ6P9yrF0L41B7kl0F66fiUNne5K/WxxwF0w/s
         Znk5lIFPlznrNza/Fj9Sgu4DTFaAs5FtWyTL6eLE3/UnyYeFEM4DUeYf1rSUS2abquvD
         fy3oXNmxTM4Dgg2/bqM+LXvddB+uEeUA17XNLRlk4rwO9AHn9JfgKcVXAHCUflRpJ/kO
         y3Ww3uE9RZsXElz/+/uxJW5KQ0sXIAS40FcaWBRSob9pE62VzyA3CuPnYXb0AZddZ/pd
         OJzIZ7+8x9Ihrgq4k4Gq4W79vqhOPt69oALc2szH/4miJsBbKjG82dXrm43gAPumtzHk
         4j5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980759; x=1797585559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eOLmWpen/6OMKJPh7tNnKxtszHY9Fn4h8gwBkRmTytM=;
        b=fWzIotSZNcfW7M50uL+1cjiCp9d3V5d5T1R2QrvPjG3BhrjXnztEIBt5tJtzd/Ekkq
         dHQt9PA50SCe6eKwj5aKWJkqQACVzlKrNLhqrdX2ExuUTjaXOLUF9hZF5TPHtCy1zn4n
         YCHLb3YJQGNiafUfscwGrgx470IfN25xIfIMHzEuhTKX6jG57jddvUaFZwpJim4V9ZuR
         LrC8m/9nqTjp2wjDG5wXoTJH20P6uG+BJv5pemGzLTx9gBQ9tLKjfzRXlQoFOmvqrF0M
         ILDJ2rL5TxG/uyU2253tmFmdPA6sxNwsIdDb0kEv5T+F+BhwIYXcpNzlDcERBWKwqkZu
         feOA==
X-Forwarded-Encrypted: i=1; AL+hErHdRYbcPL95hL2578D7i4+3sp1yDl0xTrsnj5/ivtwWkCm9nUMM1k8vthGKcXSOphXipioONnI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsayZUHWRbATJVHT6QIjkxHTh9Ly7FuQSs71EaFSzGA+Arnu2V
	WxOqZXVm9KR5B4J3ZAW2txmaQvtUw99EzJnhPeHvyAXdTQxiQymdRS6Y
X-Gm-Gg: AZFdTZfi4D9ZiDjMIaBrcoGNtjg+qmuopL80hl5MlwStW8cXonvWP2E4G6ojqtgn/nF
	FXJWJfnfa4JHK4CnPqxxneY7u1kogsVDHUIfUe3hZ6jFzoLWxTofnEh+B0cKPsxvr02ORiWJBG8
	TBR3vx90PSnd7u3aXKykVuiawj36NTaJ9gAvY/beMMLXljPC/Imd+GYI/3TfzKjmw/uuv2s491k
	DyPkPZ7cIEvfxSzeAVX5FP5c7qKcRDtwVpBCnttqaDn4K0pVe1WzPnxU052whXFvOUXKsLzKSqo
	O9a6dr3TqkXC5CjXxkd2fL4MaCbh4AXdNDe/+iOCUklhrY87TJNLz4gdHa/5V8wNVNf9G55LuL9
	PMBOoHqZ9w5sjV9OTEc1uoAaAH6pwPlcKobOX8+K4Sllz3Jgyk8j/GOF1xGxmLM0FFEWzal5Qdo
	b3cW/MKDhTWVRw96iVShyjkw2qw362lnbMfBDkmOL8E12IU49cupGvtdnLQtesaQARu7pQh5Lp8
	2bN/iw2j9Yy7FEJRZupjyrFScR4UtTkfCLOZcW7FK9iBz1g4bP6vcymSY36SK1cnOM3W8vRNI9z
	CGFuS7gEayJcsEPmx1o+remKN0OpBixVsuFE4Z06VqXoGf2C
X-Received: by 2002:a17:907:1609:b0:c55:8fff:b92b with SMTP id a640c23a62f3a-c55d1170919mr148339066b.37.1796980758602;
        Fri, 11 Dec 2026 01:19:18 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc812dsm60074866b.77.2026.12.11.01.19.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 01:19:18 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v4 3/3] wireguard: selftests: remove a peer under load
Date: Fri, 11 Dec 2026 11:19:14 +0200
Message-ID: <20261211091914.20358-4-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211091914.20358-1-apasichnik9@gmail.com>
References: <20261211091914.20358-1-apasichnik9@gmail.com>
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

Remove a peer while a UDP flood keeps its receive queue busy, re-add it,
and repeat ten times. Packets left on the per-peer receive queue keep
the peer and its keypair alive, which the created/destroyed object check
at the end of netns.sh reports as "merely created".

The ping after the re-add makes the new peer handshake at once. Without
it the other side keeps using the old keypair until its own timers start
a handshake, nothing flows in the meantime, and only the first removal
happens under load.

netns.sh sets message_cost to 0, so every removal under load logs up to
1024 "Packet has unallowed src IP" lines, one per queued packet. Ten of
them overflow the 256 KB kernel log buffer; the object check then reads
an incomplete log, reports peers as "merely destroyed" and can miss real
leaks. In the worst case the loop logs about 1 MB, so raise
CONFIG_LOG_BUF_SHIFT to 21.

The loop adds about 13 seconds to a run. Without the previous patch it
fails in every run with NR_CPUS=1. With the default four CPUs the leak
is hit much less often, so NR_CPUS=1 is the configuration that checks
for it; the comment above the loop says so.

Signed-off-by: Andrii Pasichnyk <apasichnik9@gmail.com>
---
 tools/testing/selftests/wireguard/netns.sh       | 16 ++++++++++++++++
 .../selftests/wireguard/qemu/kernel.config       |  2 +-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/wireguard/netns.sh b/tools/testing/selftests/wireguard/netns.sh
index a8f550aec..78b7c421d 100755
--- a/tools/testing/selftests/wireguard/netns.sh
+++ b/tools/testing/selftests/wireguard/netns.sh
@@ -207,6 +207,22 @@ n0 iptables -F INPUT
 ip1 link set wg0 mtu $orig_mtu
 ip2 link set wg0 mtu $orig_mtu
 
+# Remove a peer while a UDP flood keeps its receive queue busy, then re-add it;
+# packets left on the per-peer receive queue would keep it from being destroyed,
+# which the created/destroyed check at the end catches. The leak needs more
+# than one NAPI budget of packets still queued at the removal, which is only
+# reliably the case with one CPU: run with NR_CPUS=1 to check for it.
+for ((i = 0; i < 10; ++i)); do
+	n1 iperf3 -s -1 -B 192.168.241.1 &
+	pids=( $! ); waitiperf $netns1 $!
+	n2 iperf3 -Z -t 2 -b 0 -u -l 64 -P 4 -c 192.168.241.1 >/dev/null 2>&1 &
+	pids+=( $! ); sleep 1
+	n1 wg set wg0 peer "$pub2" remove
+	kill "${pids[@]}" 2>/dev/null || true; wait "${pids[@]}" || true
+	n1 wg set wg0 peer "$pub2" preshared-key <(echo "$psk") allowed-ips 192.168.241.2/32,fd00::2/128 endpoint 127.0.0.1:2
+	n1 ping -c 1 -W 1 192.168.241.2
+done
+
 # Test using IPv4 that roaming works
 ip0 -4 addr del 127.0.0.1/8 dev lo
 ip0 -4 addr add 127.212.121.99/8 dev lo
diff --git a/tools/testing/selftests/wireguard/qemu/kernel.config b/tools/testing/selftests/wireguard/qemu/kernel.config
index 368fd9d60..1adf7cb6e 100644
--- a/tools/testing/selftests/wireguard/qemu/kernel.config
+++ b/tools/testing/selftests/wireguard/qemu/kernel.config
@@ -67,7 +67,7 @@ CONFIG_SYSCTL=y
 CONFIG_SYSFS=y
 CONFIG_TMPFS=y
 CONFIG_CONSOLE_LOGLEVEL_DEFAULT=15
-CONFIG_LOG_BUF_SHIFT=18
+CONFIG_LOG_BUF_SHIFT=21
 CONFIG_PRINTK_TIME=y
 CONFIG_BLK_DEV_INITRD=y
 CONFIG_LEGACY_VSYSCALL_NONE=y
-- 
2.43.0

