Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533025;
	b=365IqGc81DqQTtdPSkycNltG/JkkXYxhZGV+OwgGnvFsfDe2uFC94sh6w+7AYKGNROb2
	 raxn4bOM2YOJhmq58E7pQmRmheu9Dhm9BoglTYkQofqktsifmaul+fNh8SkGaBZlj5osy
	 OmoPpUEYQs9FYDmpRbo/e35hSnjJ1haXopuYSrySfcZWn6kpy1E0fhEzdZNCt8FfgQPom
	 +/Dn/pTiTSBzuD9NY19lb74d3CLj1XMV24XeOCviLmif+nS9S4IwzlBcXt5FP3CTDzmiJ
	 Bay0amAhgu9xrQSqYSbfAc9qjnUcj1LcVL2KnP9txCwwTM/dFsk7KSVlNfkNrBRRA0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3tkK6Qe7FqptZcC5UwuOSahFFw96WfU5Nq8tpTFKugQ=;
	b=AQiysaM5NBA/IUXzPYz2+bcFai4KTc/lKyM1Qo5v6HMLvhQ//g18KFz0XuVTk5ZAmRIs
	 HtFZXXpe2bYpEDmWG2d1vA3ixSqa7qphxztp3+bvM9MvqspS+76qW2SZRS/btCfzQT4Sv
	 h+4VH+ZkHo/3+KzD9D+IXo2TJ9yUuwqIfx45BJuWjI8nNWDZwsOBOYMm0uU9K5nkFWF70
	 3rSMRKDcLiu3sXLijt47swWipllyrOTKZ4Sr+upy5uIiLIfl84jfyrFdEKx2T/plNuprU
	 psgGzq6/Kc72vzvuu2wNsZB9+RyXrUEzg1waBkj2UT+Ul/GRWMJFgx+zhp4AqvIH1Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=W49aNiJ6;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0FB606A339
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F0FB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=W49aNiJ6
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cc751eddf25so823110a12.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533024; x=1798137824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3tkK6Qe7FqptZcC5UwuOSahFFw96WfU5Nq8tpTFKugQ=;
        b=W49aNiJ6Wh13IxtUrVQjFKKUKEe8JrtKdkAHIuBnQfX3RhoVmYDZViOiFVgmxqqo7z
         xayeW/ZGAGXHjIEFlj13fucH1ZfBRb76pTiVt+sNdZ9neEyw8OEOQQ7BECKiJUy6NVBm
         y+qVlzP7apXAjW2ncT8oZlctnjmE30lzREcyUqVwQmZWRhAFGeJEdFLGhSZSgjGa3r7F
         ybtqYYIHM81dA4ZXii43rIdElv/7P452GdLMGZDWIKCt3Q9KWNDJlcdgZZ1gk9LoXam4
         rr+X5UPKvbGGUtjqQEXw8mgXqZ6IKHKm7JfB5lWeMqGSQ6SFD/SW5jYRjIc7KZYPkEA7
         ujPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533024; x=1798137824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3tkK6Qe7FqptZcC5UwuOSahFFw96WfU5Nq8tpTFKugQ=;
        b=qD1xQHfO/Ry7rj07278s42LwYagd07jQVqnUqIp6RRrxcizORRNmjf1qt/4qK/mGLS
         HuFZOpomD+Hby94iw0LytcnQ0BIcvrRhn4ourxaZUAUI3nMy09mYOo6joKZZ5Au1Ifs4
         HFA3HEJD9gZD5lUepSIVMh3m7Lll2A9qq8/9+gEP6xXR0o3w25LCCD76AA1GwjYX2QJq
         KuhZbxP16f0vOnx4w9wRHY1xWllzBCzqDZwmUEPIFlMhL6j3rRBd0Bi8jp/6gjXzn57R
         msFixeusLo7c4TdYbNuHEsVb6jBavNcY0nmcXnF14xZcF1znccCxJvYUKhKpgtG+oiqt
         S2Tw==
X-Gm-Message-State: AB4q+uEVS/ArqNV7UJYWoU3hqImZav6Ri5YDODfs45zmam6zbBBZLFQb
	aSEu35lF9wHXzL62Dd3iABhZ9lVmLarm3LkL6J5IkmkTZ5lkaF0ztnY+I/hKRI6veKMZVyZMS0N
	8QD8E4oUX+g==
X-Gm-Gg: AZFdTZdKzIyq2OTDukIwh5FQBSvw+A5T+fvESJWNCxFBosblb2QoYvFWzm9NC3V7p51
	PHtqvNzxGUDMITW4JgF3IhpdSJQILzKw68C40vQSanZNqJVb296zFeML6LjWitwoude5gijn1iA
	+tfsoGaOTV9WQ6tNlRbDiL9Gq1B7T5rMR3s+FCkrXlE0gAKQnq3jM3UEp2qzOmuSBq5hpZkZkwy
	AFJPqej0+rjylCSFDoPGTDEw+QZ1QJtteKhkdSSlJAGSoTDqbwQh7Ze/mLkBvlekMixtWMH3rWV
	Lob/vgPfjKCSueVN3Ig+S9fC5isvr87pbD8V/3ASrlqwqT1JYhY3gM2067x6BBMC6BISE9URrko
	de+T/L2/jD8hj6JnbSY2GRnT+HwKPiYxlC6jTNQYPcMdD61+ycKQzLFtvPyprY05VyP9WSWqe2P
	oN2+zZ4ASsU1wXKNHAeYyOiBikNP6No4lAReRJZ7B5dvhPgT6ycWFLZzoE4DgbIWmAsSVIjQMGB
	VJMUJfHnjtCB5vSQ5/4QezcHIX9VdPnpEGQy40ebOABpUuwf7XsQtScmyhj7UR8UViDyw7/N1Bg
	q817b1tuv2jO+reatOOIx00zHjfANyjsqAxkvAlBtdb/rxnqWoQ3SKfArSv2zl4ZFE/TzpNhh1T
	JKPxxqE7Oo48=
X-Received: by 2002:a17:90b:278f:b0:3b9:5c8d:25a8 with SMTP id 98e67ed59e1d1-3b96ff96affmr1863554a91.30.1797533024504;
        Thu, 17 Dec 2026 10:43:44 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:44 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Gerhard Engleder <gerhard@engleder-embedded.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jeroen de Borst <jeroendb@google.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Praveen Kaligineedi <pkaligineedi@google.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Meghana Malladi <m-malladi@ti.com>,
	David Carlier <devnexen@gmail.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 4/9] ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:21 -0700
Message-ID: <20261217184316.28888-15-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If ixgbe_xmit_xdp_ring() then fails, the copy
is leaked. Free it.

Tested on 82599 (X520) by overrunning the Tx ring through a loopback
plug: each failed XDP_TX leaked a page before, and none do now.

Fixes: d0bcacd0a130 ("ixgbe: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 0d56466956c1..37ca74862331 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -131,8 +131,10 @@ static int ixgbe_run_xdp_zc(struct ixgbe_adapter *adapter,
 		result = ixgbe_xmit_xdp_ring(ring, xdpf);
 		if (static_branch_unlikely(&ixgbe_xdp_locking_key))
 			spin_unlock(&ring->tx_lock);
-		if (result == IXGBE_XDP_CONSUMED)
+		if (result == IXGBE_XDP_CONSUMED) {
+			xdp_return_frame(xdpf);
 			goto out_failure;
+		}
 		break;
 	case XDP_DROP:
 		result = IXGBE_XDP_CONSUMED;
-- 
2.47.3

