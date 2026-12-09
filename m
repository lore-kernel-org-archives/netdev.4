Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788130;
	b=tgKxpIacdjOX5hqriOt2MjgoL2xanxhNcUVh92bcsJpSTLYObmkQLF7htnRDB1TeJ5hg
	 CzKE7G/wOpQIeZizSq6Le9b2lk4em00VzEfKFahvC0RujH9mroqhx+LJKp9f1ZzxDOsgH
	 RSdSbOMccFE0BZ3fzrlzXMHMIMAKB4k2jsQVAutiVqQi6ffZrXtZeWCaZnkJnAtZc1rl7
	 xla4rY+00pmJdJF/FIrv7SKUUgll6KMrvrE12px5eYzIie1/fuVmvlFwCtwYFgD72pZAm
	 LMRLE9UQwshHpkTdqM02iir38i+BqbHJlVezi5MpZwnsONBK9Qrlruti8H5qlCUh/Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788130;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-CM-DELIVERINFO:X-Coremail-Antispam;
	bh=JZ6xCpf/NHxcTRHQl5R05a+mraiewIhyd67GeigBGYA=;
	b=mE70LBBQOMy2YhGqXpRjVr25DL7+NFdqP2e/YvcZ4w9TzPyi61/al0RByZxZpMagK0sZ
	 AEK+O3IXGs/LkbjRdb5IPagsy7Np353Km3uTvp/dhAvEkVYH1+sl3QqZHh+7TW3uWJa1U
	 JtnU/k6YQVGFiCoo/nUXZIG65yZPWl6jWkcATY2JdnJiE1Qhj+0fBIEvIF/h8z2jbhoC0
	 wFrszLeHyRqh12dvnmD3COp3Qdq8kwNudqoNrfTtUakSr6eY4zBBj30LZqQ0HTiCWaon9
	 Xo0eZn+D2kw1hVk1aClznCw0BIobZm5mRAH1yoiOjwovVQPTnbBzioL3GCMAnddynCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=zju.edu.cn;
	spf=pass smtp.mailfrom=zju.edu.cn;
	dkim=pass header.d=zju.edu.cn header.i=@zju.edu.cn header.a=rsa-sha256 header.s=gw2610 header.b=hxloVy5q;
	dkim=pass header.d=zju.edu.cn header.i=@zju.edu.cn header.a=rsa-sha256 header.s=cm2610 header.b="Bo/s5bvK";
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4B39606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B39606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=zju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=zju.edu.cn header.i=@zju.edu.cn header.a=rsa-sha256 header.s=gw2610 header.b=hxloVy5q;
	dkim=pass (2048-bit key, unprotected) header.d=zju.edu.cn header.i=@zju.edu.cn header.a=rsa-sha256 header.s=cm2610 header.b=Bo/s5bvK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=zju.edu.cn; s=gw2610; h=Received:DKIM-Signature:Received:From:
	To:Cc:Subject:Date:Message-ID:MIME-Version:
	Content-Transfer-Encoding; bh=JZ6xCpf/NHxcTRHQl5R05a+mraiewIhyd6
	7GeigBGYA=; b=hxloVy5qGDErKdz7SA5+UhzMEZqyNEovHfgwffg4AbBmU/BnOe
	99gvjnzHmy7T5SCPArzi9DKjI5Tkh3uB++RlPJE74p6pyZSm5B/4fzLyJI5cCcLu
	ZBBySD2VI4GjP3Q3IKZvkPhDz2tYAQdaBW6FuX1VvhFs+OJUJ9vBSPtk8=
Received: from zju.edu.cn (unknown [123.60.231.41])
	by mtasvr (Coremail) with SMTP id _____wA3EX6bzxhrg+1eAg--.3262S3;
	Wed, 09 Dec 2026 11:48:43 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=zju.edu.cn; s=cm2610; h=From:To:Subject:Date:Message-ID; bh=JZ
	6xCpf/NHxcTRHQl5R05a+mraiewIhyd67GeigBGYA=; b=Bo/s5bvKC5ONJWvxeT
	hAlxH7YyZW1AHcNqgxKAWbIpLqW+Mvwzsu+Zir5FioTRbhjUv596Gdsf/cxvVO20
	l7Sodx3W4alixakTQhgtSmlj1uBkoiwtMQg/3WCC0Zcq2/UX4yQejeKaWn3cK0in
	4CwoHGT2y6iPiVUHG6dWGJB/J55tSgiUAa/6KiYaQ/XPNvV8urkSm96Ah7fnukfy
	kB5mJ9qWiU7+WbdgLhXqiK2V0gGtk3b0iq34EyuZipIXR0LNB9lAav4mBFeOaSuR
	MJX2uNt544vMamt/L4nZLHawRUOYC3PYzEvS1tjsHcaaazQzKWdHs/H7SoE+IU0X
	vD+w==
Received: from ubuntu2404-234226.. (unknown [123.60.231.41])
	by mail-app1 (Coremail) with UTF8SMTPSA id yy_KCgAHF4SYzxhrdFNiAQ--.20198S4;
	Wed, 09 Dec 2026 11:48:41 +0800 (CST)
From: Lin Ma <linma@zju.edu.cn>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: netdev@vger.kernel.org,
	linux-afs@lists.infradead.org,
	Lin Ma <linma@zju.edu.cn>
Subject: [PATCH] rxrpc: Return -EAGAIN when rxrpc_wait_to_be_connected() times out
Date: Wed,  9 Dec 2026 11:47:27 +0800
Message-ID: <20261209034727.3119489-1-linma@zju.edu.cn>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:yy_KCgAHF4SYzxhrdFNiAQ--.20198S4
X-CM-SenderInfo: qtrwiiyqvtljo62m3hxhgxhubq/1tbiAwEOEmsPex8V3gATsG
X-CM-DELIVERINFO: =?B?u1ep+gXKKxbFmtjJiESix3B1w3tPqcowV1L23Bze5QtIr9Db75bEBiiEybVhThS0pI
	APHo/Dj03YD8CGyP9hjhOn6iDcwVwv0zmr3OKXrx1H2xNs5+yKSld9IpgNWsTQicJlzBgm
	9Ukpk7Pte8CNYnPVS0yeK1Cy8ujZ4g3EnVDBzghdlDLuZi0zjOJRuW0AkWXhNw==
X-Coremail-Antispam: 1Uk129KBj93XoW7Kw4kZFyDtry5ArWUWFyxXrc_yoW8JFWxpr
	Z0qF47Jrn7Ar1IvF4xCFWkuan0gr4kWFy7WF1Y93ySywnrtF93GFy7Ka9xt3WayrZ7J3W8
	WFsaq3y3AFWqywcCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUvvb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IE4IxF12IF4wA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AK
	xVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0UMc
	02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAF
	wI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0Y48IcxkI7V
	AKI48G6xCjnVAKz4kxMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I
	3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxV
	WUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8I
	cVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aV
	AFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuY
	vjxU72NtDUUUU

rxrpc_wait_to_be_connected() loops until the call leaves
RXRPC_CALL_CLIENT_AWAIT_CONN, calling schedule_timeout(*timeo) on each
iteration. When rxrpc_send_data() is invoked with MSG_DONTWAIT or after
SO_SNDTIMEO expires, *timeo is 0, so schedule_timeout(0) returns
immediately with the task back in TASK_RUNNING and the loop spins
without yielding or exiting.

Break out with -EAGAIN when !*timeo so non-blocking and timed-out sends
return as expected instead of busy-looping, similar to commit
8288ba942cfd ("net/smc: don't spin in smc_rx_recvmsg() while a pipe
holds spliced data").

Found by manual code inspection; not runtime-tested.

Fixes: 9d35d880e0e4 ("rxrpc: Move client call connection to the I/O thread")
Signed-off-by: Lin Ma <linma@zju.edu.cn>
Assisted-by: Antigravity:Gemini
---
 net/rxrpc/sendmsg.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/rxrpc/sendmsg.c b/net/rxrpc/sendmsg.c
index 312be27ca75b..bdde532d8748 100644
--- a/net/rxrpc/sendmsg.c
+++ b/net/rxrpc/sendmsg.c
@@ -75,6 +75,10 @@ static int rxrpc_wait_to_be_connected(struct rxrpc_call *call, long *timeo)
 			ret = sock_intr_errno(*timeo);
 			break;
 		}
+		if (!*timeo) {
+			ret = -EAGAIN;
+			break;
+		}
 		*timeo = schedule_timeout(*timeo);
 	}
 

