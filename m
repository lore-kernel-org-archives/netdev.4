Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770491;
	b=UaS6V0fqhcqDSTDJkMuUtikeWKcnZXqOtR0/Pns4GlsWYUvlSqKduPnt8dF94RQQmf1A
	 /87OmC3ybGJOn//klO2+xqOTMlzbDLekPVtxKi6o0ds4IM10RkGjFfVKx0A72Gsenc9Yi
	 prYyNV+CS2jUlB8GvgVw1X38lHEwI6EzIwjUD8ONMM4gvaCvNdICaqSInEk+Pl8I2k90o
	 5lUy7HVK6SsPVa08DqEo/aqhZpgwBwyANHkSHxj0FTX8sVHEaEJzCMjqlVxn1CFec7eaH
	 5rN77mCejmRMSv7WFS+DuD0S6hIoViTHiNAkv2H3sMef7HV0X6//iEkzBVYQLnaqj6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770491;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=QB5KiwDNNkn5Qgz730ux5l5XgDtMYqyxVUqiIaZr/mM=;
	b=kjTTEXRVwfA7tlJyd3x4fYBbAiMb9R5nFOnDrWGmD+53JdDtccA/KielVRNpR7MoNfJ4
	 y1OhEyz1WPmsDyzwCLXxINavXYjeci8FKiBXhNJP3nzrmL7PtwB5iMcKxKAxeDeHHw2wx
	 UFyAQ9Aq8pmoiyjM2+fzGUYpJboGvdtC5TC/EIjp78LoqXTpXTjqFd9KnThpoaEDgjd5V
	 zopyy/hMzNuMBVnadwOjmZZ+h2sIyNh3jpuQ2zPXq4bJ8sq7zONquRRIP9xE1lMJ4gh99
	 Ld3xXPjiQK5Pp9vTtSd8s6pQKfCTj45H2EjyBqJGiRnuHBK/nKCw7FbPVl7MFnvlm7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=MCdVNHX9;
	arc=none smtp.remote-ip=136.175.108.23
Received: from mail-108-mta23.mxroute.com (mail-108-mta23.mxroute.com [136.175.108.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C13D606A684
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 02:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C13D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=MCdVNHX9
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta23.mxroute.com (ZoneMTA) with ESMTPSA id 1a2cf13568d000b42b.01f
 for <netdev@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 01 Jan 2027 02:28:00 +0000
X-Zone-Loop: 40c66bb485dd2f75165bc8267650a1a0199076daa106
Received: by filter007.mxroute.com (Postfix) id 4k0nlz5fb1zWZgt;
	Fri, 01 Jan 2027 02:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=QB5KiwDNNkn5Qgz730ux5l5XgDtMYqyxVUqiIaZr/mM=; b=MCdVNH
	X9X9Ub9Fa2p3lgglZA1cz6rZ38iEegrWvBKuBLLSJL5//UKojQW2+MKzd9TImTFQEbGjWkrIDLEK/
	N/JZrtY9C8d4VO+4YyfVJoR5lGQ2bqEQ+WfDJ45yBiIUkGB5v6eRPVle8g1k4cTRNrMgmMRXi/NN0
	OsEZ1qNGdRLa6KdPOZt7fEPojXsWroMJNxv4Rkq83gcGrVZrYBoDdqD4rq7hEsVpiYKBiBjWnxc1k
	3TSJpP8VLp78ClQR7F7ooWT2E1qP6P1AWXc8hcsctdFlpnidjD9jJFbC4n/2DihwWE3IkECtM2GW+
	zDUlIyyTY/4QnNib9hQpGcsSgZyg==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xjSN3-00000000AQC-3LT0;
	Fri, 01 Jan 2027 03:27:57 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 2/4] selftests: net: udpgro: do not attach an XDP program
Date: Fri,  1 Jan 2027 03:27:43 +0100
Message-ID: <20270101022745.2684701-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179871382184.2435140.926432096527393434@kernel.org>
References: <20261228224107.3297441-1-valentin@devling.xyz> <20261228224107.3297441-3-valentin@devling.xyz> <179871382184.2435140.926432096527393434@kernel.org>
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
X-Authenticated-Id: valentin@devling.xyz

On Thu, 31 Dec 2026 10:43:41 +0000, netdev-bot+sashiko@kernel.org wrote:
> Should udpgro_bench.sh get the same conversion?

Hi all,

Yes, I'd do that separately. -G only sets UDP_GRO on the socket.
udpgro_bench.sh has no tc rewrite or tunnel packet counts.

> This isn't a bug in the code, but could the message say that this patch
> restores lost test coverage?

Yes, thanks! I'll add that and the Fixes tag [1]. When I traced
udpgro_frglist.sh, neither TCP nor UDP hit skb_gro_receive_list()
until I enabled GRO. In udpgro_fwd.sh, "UDP fwd perf" now takes
__netif_rx() instead of veth's NAPI poll.

Both scripts check ethtool settings and passed with KASAN.
udpgro_frglist.sh catches sender failures too.

Neither checks for merges. I'd try DNAT in "UDP GRO fwd perf"
to avoid matching the local socket. In udpgro_frglist.sh the tc
rewrite breaks completed checksums. I'd use checksum-neutral
addresses there and check tc and receiver failures separately.

[1] https://lore.kernel.org/bpf/20261230013203.40668-1-valentin@devling.xyz/

Valentin
