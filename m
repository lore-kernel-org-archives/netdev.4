Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038500;
	b=CkMyeURp0rUv4gIq1+IZUZ+VEbG0aGZRmg99BTiOKJs3u3c5iAEDSsbc0Wz98ir0GGdJ
	 dxasUq2BAUppgH28xZi993ZXc6BWIZ8V2x/Idy9ae2mGDBTUIILd88qGDD587fe0aDDIn
	 6ScK3ozTmjBJF0RyrSFEIQT1hOuJ0qLw9Qm7HwS+Usgdhwe3LJyVK1JxI8X0tmEO1P5CX
	 R2iEhPovsod9jXcMRCfMkztyGjqJQi49sH71iLLOc7UwB2GzkS1ncOGxAm2BRMXKY81x/
	 fnaF52794xPXc1Qc8yXWYDrp/A6ixLgYmzYOcxAQF+Tms2GWDYa4zsElbrzYy4ylw0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9RJes0UOy23qdmjbot6aclfkcl236wNc29ziYhZZaT8=;
	b=CR2A2oo+OXG009SwjLBUcZjkeCappTprTBAwqvCJvdFpbRcj93aT+RjixiFARKdIe4en
	 TK4xGNFav8ZPUOer0PzxXw+osfj87CF0nenAbjWJe1S3Uc8lptIL55h9oXXkPHaUzjNgJ
	 UYftRdCR3/avf86NkFEJKcEMmskwILPGWNLo72U4PshNRXFh2aCAejzU0jIgl1bOmCpiE
	 zV8ysMDbHyN65Yp8rIc4+BQwgGAHHnR4+DHe0cNIItUNhBd5cfp2KePF/zgmxj8Yxw3Td
	 HG4/Kk5fNao7gODJbmZxTSYe8F//4KAnDNg+Mf5bozx80cI6um03vqODzkJef6TCO/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqPNAQXa;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F21606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F21606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqPNAQXa
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5786e099cso9899869c88.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038499; x=1796643299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9RJes0UOy23qdmjbot6aclfkcl236wNc29ziYhZZaT8=;
        b=VqPNAQXa4tvVipq6J8vKEbbycu8DZQGEgt0bWya7/ZHJMqox4b2Yg/cS8et2X2EZ3/
         HxJiMfS9srEdwhNUe7Il/E4z+caxRYLBpE3JWLKdqnqIry8n0ElPGWphEIRNllWCBVko
         HUAVeDf25O5HFv5J4nVYZI86iT/l6pJ0f5kpNGiSC94+nuuEuHauLHu1q16P7Qsg5sUs
         0PnKl3by+GHZyK5D/VvyrI0UcrqzjNd2pJgQIdwYIU0dsvA+FmTNsptVccdZvbxeZNZa
         /QwVKzBT76VpNT3QSTgfg1WlEjCrgPE7dkPHZIf9hT6xuE+lYEvaBP45fKV0UtAjyUYr
         ulIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038499; x=1796643299;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9RJes0UOy23qdmjbot6aclfkcl236wNc29ziYhZZaT8=;
        b=ramAdsxbXzz0y2xDvRb2BKiJ0DPDADQe4mHaj7fokYs1xLRUcBSj5adJbAoDOwxfTu
         VBXCik36egc74TQMz8j1VGCUP5jLirtIMkKV6BJ20IykVk0gxX4/oqxQTGz3MmZcSSuT
         geB2WQvVfDnvxI2CxZ+CzVi7CV26B0hRY9Wy2GJxXSOznVpOw6m82mL3P8aGfBYB3/wa
         yJPy3AHZRFdlPP12jOec8XxERaao8V3HkdK+80TvUYhUSF9CDWn+2rfgfm87aVEHHlz/
         XXjTYGS2Du2NBkjon5Papo/Eh5w2MtZfXudtLp39gyTPT/8UWtDztTqNe49w6xfxZ91p
         5J/w==
X-Gm-Message-State: APuU4Z9VR11EF/gVzsY3w4rAnETxSmvIxpgFpn678cND3NN1A/sAWmK8
	aAsiDCMlc7DYZ37UKv+f96R2C3dAxh0EM6Tz3elYZ1RHnvZ+dVyQY5Vq
X-Gm-Gg: AZFdTZdS0IupP0+TC1Mi4IUR3hE/AUBeyy6UxDgnsvkWgmDxpPb8EgLO7GQPIorDjO9
	aGRxC3LCPryA6CBayHHAOeoUceh/u6JF5F1b9/3bmDZerIwX/RtKr1XmCrAITsLTnuaDIvbAW31
	a0FkFAHRaA6VrAUw/S1nlsdvohPIAcuT7sv/EMkVcyckQbiRTUYB1m9OxaBpJcOocAhwPKsz4KZ
	oaIwrEJFgwC1yzYiDBmDyIWTmxLW/YAlRGDX4dhJG1LwcTks8vh+Ah9C7vUWvjyHSYO4dfM27z1
	UCjX9JNfMJzHsNU0LdNXR7jFsccUdt4/lb/rMvBWn90cLZJjuyMGj3JnnMgWO0rKtWIp6B3WGtV
	K4zpj8RjrPNV31RVcB4qkY8jQFPkDftol1KP530sTu8H26I2hZHU27FBxzFX/3RqTQwu5JUA8L0
	3DgCdqeD4P2iPk3cFqhsAHYmMQ/IFR02Hf330c319SNg/jUn4ImBkLx/OUi3FqYjb4rrj3kUC5j
	PhifwPOF5H9M6pne4/QMKsv5YJhF7CGUekwLFQ9GEUo+/spE9ruSmoVA6I2eECy9F7rXUHuk8HW
	Y7q9ZCujg3vQWvDDQMaf4rusGIaajTK7wOW9aMP0BfwrcWUrwl9cauVtcVMf/un6HVI0pIv4InD
	KS1wt7TzyDA==
X-Received: by 2002:a05:7022:f907:b0:1b5:1005:682b with SMTP id a92af1059eb24-1b55689f5f1mr28804891c88.7.1796038498974;
        Mon, 30 Nov 2026 03:34:58 -0800 (PST)
Received: from cps-manycore-1 ([147.46.174.222])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm69577677c88.11.2026.11.30.03.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:34:58 -0800 (PST)
From: Sechang Lim <rhkrqnwk98@gmail.com>
To: bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,
	john.fastabend@gmail.com,
	jakub@cloudflare.com,
	jiayuan.chen@linux.dev,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	daniel@iogearbox.net
Subject: [PATCH bpf] bpf, sockmap: Stop the sk_msg verdict loop on a fatal signal
Date: Mon, 30 Nov 2026 11:34:46 +0000
Message-ID: <20261130113448.1325369-1-rhkrqnwk98@gmail.com>
X-Mailer: git-send-email 2.56.1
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

tcp_bpf_send_verdict() loops as long as msg has data left, sending at
most apply_bytes per round and running the SK_MSG program again when
apply_bytes is used up. A program that pushes at least as many bytes
as it applies, e.g. an 8-byte header with apply_bytes 8, keeps msg from
ever draining. With a redirect to a socket that keeps reading, send()
never returns and the task ignores SIGKILL.

Free the rest of msg and return -EINTR when a fatal signal is pending,
as the push error path does.

Fixes: 6fff607e2f14 ("bpf: sk_msg program helper bpf_msg_push_data")
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
---
 net/ipv4/tcp_bpf.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index 788ce08eef4d..f62c3238c300 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -580,8 +580,13 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 		}
 		if (msg &&
 		    msg->sg.data[msg->sg.start].page_link &&
-		    msg->sg.data[msg->sg.start].length)
+		    msg->sg.data[msg->sg.start].length) {
+			if (fatal_signal_pending(current)) {
+				*copied -= sk_msg_free(sk, msg);
+				return -EINTR;
+			}
 			goto more_data;
+		}
 	}
 	return ret;
 }
-- 
2.56.1

