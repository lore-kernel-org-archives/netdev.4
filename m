Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240244;
	b=nzsCa+wOhAFQAsQRpPcq2J3wn9KMHDLXzzlfha++vEZ0HOG6xxf8ZjJ5VKxM6H78S9SK
	 eCkQWWy5k6GzO25TW/BT5KuHgx2k19l4P4LhJdy13F9hyJhhO3i9NdoNkBHKjwrfdBTba
	 8ypiCEsGNIA1VePioX8N3S29sFf0vC2ATcLbkkeGxWG/6gDPXgCBGHQnHSnkQ+Y5TTFnv
	 vspQJZJZyuZgO/Z/TEXGzejNHshvgjPyicijIJXb95K7T//By+ABzaq2N5/k1aTxfL67F
	 TFCnW4s1nXnxrKKYXQ5d4lwH1s9w5j6SahOOsiWi990qa2EtBrQSxnnYmVj5jn1pZSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240244;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=RW6aCw0nLc8hOYyuUn1Xo5yWjOw8TOfH63krSt4OKus=;
	b=ir+6+QwdfU+jCduKeKj0QGfQdS1yI6LXfoI8gmwAuB+08xrAZWd7gCSBc2awNa4cq6MD
	 1y0IA8ujW4yPCACyXcrzGyqP/MlYFlGjltoK5tpopVMS4/BLBQAiWXzEgj5e6NzkkpubZ
	 umsVy+yXOlJcoVuKV8TFuaH3en3nnOiW7/DGhSvS7zeC0m2BTx6uTem4HSlrT0lTdUOJ1
	 j1oH/4MMvVcZOvbqmdL65tFCOA2rsQ8ANHqoG5NqKW1SnqdV1W1p6N+GXZITPWgrttcSf
	 5I6Qo3kLPUPBOagi+1+CoV4d0SalEik/7+AoxmLl08yHU6YIZUZnDBTNP8xW+YMPi0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=E3dpKzUN;
	arc=none smtp.remote-ip=43.163.128.48
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC41F606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC41F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=E3dpKzUN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797240234; bh=RW6aCw0nLc8hOYyuUn1Xo5yWjOw8TOfH63krSt4OKus=;
	h=From:To:Cc:Subject:In-Reply-To:References;
	b=E3dpKzUNcZfLX8ijhsBplIymT5faLQblp9X9Vn260dDBtDnUKgqPlruIc2Qx8DgpV
	 wfzzA2m3abf2jsMmULJe3uUlvb8F0KVDQko3pI/+Mblfni2+7wpe0r2hrOC+PjSe5s
	 VXugOGUTI8lEACT4jgSa001F1rdGenSXg68sGpUk=
Received: from kyz.lan ([202.108.31.47])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 5F4B0E7B; Mon, 14 Dec 2026 17:23:52 +0800
X-QQ-mid: xmsmtpt1797240232tahoxy3q0
Message-ID: <tencent_E373760B50688E2544E0D736C6B0FB71080A@qq.com>
X-QQ-XMAILINFO: MZtEYADUG4AgPRsuGin6dEuigqn0jU8n5u8OzDfHyGNU6dTRYrfqomy6R3iJdA
	 WibANpZ89O3ujyz+zBo3H3dOlXZ7lP8FmCgM3Y9xY/Z3o+l0UkK0apdbU+QyLbZGjQiZfS9s/wgt
	 DKXUohvtkoFLhWtfU5S2ttczcdgLJYcjFoZHUrUsWHLWNjwhsoXxeuSecGY2KHcxNQN3HY6s4llv
	 K+4yd18Rz96QRW00Qv5V0SgcVc+Br9oIznzcsYwJ5ypCyFnN8utPpi05sy3sl9IkBdTO8Y81ceYj
	 l8OdYtBYeH9yg3Xi2TbknBGW8jOhgmcWQiQfaQKZ3rtnGa5I3Unxs2fSxapPxJeUfnixAAYxoY1n
	 zSEnRRPSO8v762bYgR5BojM9d6YeNbdxpyGYu4f6Rqz8FNs5GA81wY0nmPCevCzkCMyAJU8p6nTm
	 ihlqzXTd1PszCMPpGyXzWioW6GBuFUdBu2XkE/OKM+LAjkd+uB8SjTsiCE4QM4M0BPPwNsq0sKyI
	 sLzG2wraVVZw5y1ZWW4LqdFnIyR444dQ/BD9YMRKU5hWg6GSq4T6MTW5LlGFhjJ5egMbV+MWooNM
	 OJzay93J5ThYuV7YR7taW3J+pxzbpeLQ1yT0KuKxALu5vEWP/AOxqKBf/NhB+GLCXrrSx6E2pC16
	 R8KhThmqhjc8Br2I3AHdo2jAYpJpBpN1CBw96UcFV/xpIwpcX34zf0uHW6eN59MqrkrEbOkuiNz9
	 OE0wY0kW/ruq6h1SBME9tOyHeh2Zg+DyI56l1bJBUSFb9CE8uPmOqqG1pE6TAAeRAF2BXffc+/rW
	 gJslPSGba4kOpryQZfoI8P2tKY8XgVeohODAgmCavnRlxbicly7boggJlB+Ks+q4x9qoiTfmFnQE
	 HbnBob1Uz7PfueJyjoNuSfBUuQiA1MeCaQaWEFCjoqoKUZcFHki0dSVK+pW9/j3mPeyjjsXiOFoS
	 tvafdr+b8fuyXGt4zb2DNCfBYTZlL0XYIVm+u+TNZYBWu4uem1TrhXjAKNtGgNgtwz4kXNS+JTvm
	 GKa74bHZoc15kxzMlm9Cm9Js1DBDcGWmqK9hhPRA==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Yunzhi Ke <1578597627@qq.com>
To: netdev-bot+sinfo@kernel.org
Cc: andrea.mayer@uniroma2.it, netdev@vger.kernel.org, dsahern@kernel.org,
 idosch@nvidia.com
Subject:
 Re: [PATCH net 0/2] ipv6: sr: fix RFC 8754 receiver validation for SRH HMAC
In-Reply-To: <179723986894.3294.15171236082036519976@kernel.org>
References: <tencent_7B028D9CEC2D1C8B9C2602669A010947F808@qq.com>
 <179723986894.3294.15171236082036519976@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

The issue was found by AI-assisted manual source review: an LLM-assisted
review of the SRv6 receive path against RFC 8754, not from production,
syzbot, or a runtime fuzzer.  The patch commit messages carry
Assisted-by: LLM.

It is not theoretical: a reproducer was built and run against v7.4-rc6
and v7.4-rc7.  On the unpatched kernels it triggered:

  - B: a signed SRH with Segments Left outside the segment list was
    forwarded to an address taken from the TLV area;
  - C: a replayed HMAC TLV with a different destination address was
    locally delivered;
  - E: an End.DT6 packet with a different destination address was
    decapsulated and the inner packet delivered.

After the two patches, B/C/E are rejected while controls A/D are unchanged.
The reproducer and logs were sent privately to the maintainers; the SRv6
selftests pass and sparse is clean.

The patches also carry Fixes tags and Cc: stable.  I am not reposting the
series for this; please take this reply as the discovery and verification
information.

Thanks,
Yunzhi Ke <1578597627@qq.com>

