Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.77.167.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239038;
	b=Q1n+lx3fKY++2X7eW5UnL/lqr9Mq7VG8mtSMa+/kXDl4ctbPg50AuHEUVYeuT41mCvx+
	 5CEBWMO5eYDto+BKfnrdrXcMsYEiwYDoo2WivsVS7YVG7DegNVon6+BTvTcfpsh+0Cn4M
	 8vU6s29DrexNWLXeG2NDPyzOH+iMnldXY90Y+Abb/tAPWt3yAl0Cp0Xme3Z4+6KZrbP9w
	 k3HUE2VfEmys+/3vdjpFztwchkjVCL2UpVgK5WZiPyBWk56USMkHFHo9HywJ/RK6wuCcv
	 QJ9n4fNU8cAUCtT1CrPPNiZrjs4hgPgVEjd3cnPPTCo8uPqJAtKvz+/oXcamLFpMi/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239038;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=oTs7Pwvf23J86QMXa0AAf7c2Oo9tRJ2R00qw/wERg+I=;
	b=aIHH7NUZUZsCu60yCLPUqELEHEB4BeyvdNzb1xXrcDcTDvMM5V+0EMX/EXngQ/iUc0Km
	 IP81bSX9t3+VC+BHTDz9FmnazznVlgUNyaAewn9mm0cPaisQs56WYSeIbMwTUMFR8WSzF
	 B3PoKMf+BoNbTsNP752y731uZMLpbIxluwplaak0NH7RUaD5ZfoFHdLWJQPE2vCFCQ6xN
	 WrSs4OrGPj5ylbYUsGyryZkbhyqEoPk27/GxLO8Nz+yhHIw/y15NgwmxmLVCRVlP783pu
	 OznlXE1HGeVSTrSY8nOU5ssiXadel8q47jVar52Z20M0jPoEGNOULwI+NxO8rOPjv2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ens-lyon.fr;
	spf=pass smtp.mailfrom=ens-lyon.fr;
	dkim=pass header.d=ens-lyon.fr header.i=@ens-lyon.fr header.a=rsa-sha256 header.s=2024 header.b=uQKJRzWL;
	arc=none smtp.remote-ip=140.77.167.80
Received: from lxc-smtp1.ens-lyon.fr (lxc-smtp1.ens-lyon.fr [140.77.167.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C67606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C67606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ens-lyon.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ens-lyon.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ens-lyon.fr header.i=@ens-lyon.fr header.a=rsa-sha256 header.s=2024 header.b=uQKJRzWL
Received: from localhost (localhost [127.0.0.1])
	by lxc-smtp1.ens-lyon.fr (Postfix) with ESMTP id 554C92216C5;
	Mon, 14 Dec 2026 10:03:56 +0100 (CET)
X-Virus-Scanned: by amavis-2.13.0 (20230106) (Debian) at ens-lyon.fr
Received: from lxc-smtp1.ens-lyon.fr ([127.0.0.1])
 by localhost (lxc-smtp1.ens-lyon.fr [127.0.0.1]) (amavis, port 10024)
 with ESMTP id YVC097rkq6lV; Mon, 14 Dec 2026 10:03:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ens-lyon.fr; s=2024;
	t=1797239036; bh=oTs7Pwvf23J86QMXa0AAf7c2Oo9tRJ2R00qw/wERg+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=uQKJRzWLxM/whurlUu7IyGpFmEXjqd2RVV9T8mvrSjvq5Xx+ve7I8C2n8AlQoPwX8
	 J6HfQD6QDdhLsElTOAYom5BT0GIWb3ujOETrg9GKoNzmRtTINuljiKkRnFuQl1NJA0
	 X+wwLofcmgLdbyKWiHjweG0DqmqqcGgSfes4YHWTd0iQYLiXbeOrVI/cZ84QQSMi3U
	 73pXCdjceIMvARXObqTZUiaWnHXkFr2z0+mGY2LpidaJ3+5MKSOsR/VoQU3ymTvbma
	 B6NNcPqfyfHAEkQU+ocpVm20cwNNoE+JSI93k686AU2vsRbQThHKUC+DTfkNaMbZ2J
	 fejbrSg2tibJw==
Received: from fq-codel-lab.lip.ens-lyon.fr (dhcp-13-199.lip.ens-lyon.fr [140.77.13.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(Client did not present a certificate)
	by lxc-smtp1.ens-lyon.fr (Postfix) with ESMTPSA id 41B7A22160E;
	Mon, 14 Dec 2026 10:03:55 +0100 (CET)
From: carina.deaconu@ens-lyon.fr
To: carina.deaconu@ens-lyon.fr
Cc: netdev@vger.kernel.org,
	thomas.begin@ens-lyon.fr,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: Re: [PATCH net-next v2] net/sched: fq_codel: choose random fat flow to drop from, if multiple are equal
Date: Fri, 11 Dec 2026 19:27:41 +0100
Message-ID: <20261211182741.3554-1-carina.deaconu@ens-lyon.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211181054.3255-1-carina.deaconu@ens-lyon.fr>
References: <20261211181054.3255-1-carina.deaconu@ens-lyon.fr>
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

I re-tested using the script provided in v1:

---captured output---
queue-engineer@fq-codel-lab:~/kernel-lab/linux$ uname -a
Linux fq-codel-lab 7.4.0-rc6-g4f97ad716ca7 #7 SMP PREEMPT_DYNAMIC Fri Dec 11 17:33:13 CET 2026 aarch64 GNU/Linux
queue-engineer@fq-codel-lab:~/kernel-lab/linux$ cat /proc/version
Linux version 7.4.0-rc6-g4f97ad716ca7 (queue-engineer@fq-codel-lab) (gcc (Ubuntu 15.2.0-16ubuntu1) 15.2.0, GNU ld (GNU Binutils for Ubuntu) 2.46) #7 SMP PREEMPT_DYNAMIC Fri Dec 11 17:33:13 CET 2026
queue-engineer@fq-codel-lab:~/kernel-lab/linux$ ../run_fqcodel_stress_test.sh 
tc utility, iproute2-6.19.0, libbpf 1.6.3
==================================================================
RUN 1: Launching Flow 1 (port 5201) first, then Flow 2 (port 5202)
==================================================================
--- Run 1 | Flow 1 (port 5201 - started 1st) ---
- - - - - - - - - - - - - - - - - - - - - - - - -
[ ID] Interval           Transfer     Bitrate         Jitter    Lost/Total Datagrams
[  5]   0.00-15.00  sec  14.3 MBytes  8.00 Mbits/sec  0.000 ms  0/15001 (0%)  sender
[  5]   0.00-15.00  sec  8.54 MBytes  4.78 Mbits/sec  0.347 ms  6045/15000 (40%)  receiver

iperf Done.
--- Run 1 | Flow 2 (port 5202 - started 2nd) ---
- - - - - - - - - - - - - - - - - - - - - - - - -
[ ID] Interval           Transfer     Bitrate         Jitter    Lost/Total Datagrams
[  5]   0.00-15.00  sec  14.3 MBytes  8.00 Mbits/sec  0.000 ms  0/15002 (0%)  sender
[  5]   0.00-15.00  sec  8.60 MBytes  4.81 Mbits/sec  0.357 ms  5980/15002 (40%)  receiver

iperf Done.
--- Run 1 | qdisc stats ---
qdisc htb 1: root refcnt 9 r2q 10 default 0x10 direct_packets_stat 1 direct_qlen 1000
 Sent 18735723 bytes 18018 pkt (dropped 12029, overlimits 17945 requeues 0) 
 backlog 0b 0p requeues 0
qdisc fq_codel 10: parent 1:10 limit 1p flows 1024 quantum 1514 target 5ms interval 100ms memory_limit 32Mb drop_batch 64 
 Sent 18735633 bytes 18017 pkt (dropped 12029, overlimits 0 requeues 0) 
 backlog 0b 0p requeues 0
  maxpacket 1042 drop_overlimit 12029 new_flow_count 5831 ecn_mark 0
  new_flows_len 1 old_flows_len 2

==================================================================
RUN 2: Launching Flow 2 (port 5202) first, then Flow 1 (port 5201)
==================================================================
--- Run 2 | Flow 2 (port 5202 - started 1st) ---
- - - - - - - - - - - - - - - - - - - - - - - - -
[ ID] Interval           Transfer     Bitrate         Jitter    Lost/Total Datagrams
[  5]   0.00-15.05  sec  14.4 MBytes  8.00 Mbits/sec  0.000 ms  0/15053 (0%)  sender
[  5]   0.00-15.05  sec  8.60 MBytes  4.79 Mbits/sec  0.040 ms  6036/15053 (40%)  receiver

iperf Done.
--- Run 2 | Flow 1 (port 5201 - started 2nd) ---
- - - - - - - - - - - - - - - - - - - - - - - - -
[ ID] Interval           Transfer     Bitrate         Jitter    Lost/Total Datagrams
[  5]   0.00-15.00  sec  14.3 MBytes  8.00 Mbits/sec  0.000 ms  0/15001 (0%)  sender
[  5]   0.00-15.00  sec  8.61 MBytes  4.82 Mbits/sec  0.369 ms  5970/15000 (40%)  receiver

iperf Done.
--- Run 2 | qdisc stats ---
qdisc htb 1: root refcnt 9 r2q 10 default 0x10 direct_packets_stat 0 direct_qlen 1000
 Sent 18808014 bytes 18079 pkt (dropped 12009, overlimits 17988 requeues 0) 
 backlog 0b 0p requeues 0
qdisc fq_codel 10: parent 1:10 limit 1p flows 1024 quantum 1514 target 5ms interval 100ms memory_limit 32Mb drop_batch 64 
 Sent 18808014 bytes 18079 pkt (dropped 12009, overlimits 0 requeues 0) 
 backlog 0b 0p requeues 0
  maxpacket 1042 drop_overlimit 12009 new_flow_count 5661 ecn_mark 0
  new_flows_len 1 old_flows_len 1
---captured output end---

