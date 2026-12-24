Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143901;
	b=azehtUpK37XV47SnLIDo078PPL3+w8+BR68ZDsG6L9JI6cgXSQRRY89ru0f66uwr+sSS
	 L0CDLpbJpHqs841LUlALW5ZPIXTzHhEliyl0hGmZuABeZFBzi5nCmYU5Rfy8lpE6W2utr
	 2irDN6G83pD8+S0Bkfnk0tOGu2bUl1q3xbYh9HW7gU8LKCsyp4z3lBennDEB8TYYXIOUa
	 6j75oslbnuVI0rSgpBGrsmCuUQZAxbLOnhnB2Y6FTWF/IawZ3Nfnys2U3xuf+Rrz5QIEu
	 RkKOXJ5RpKtx6YQfyVoKZsDeHJn3R47VEV1fnBr1M6VTuSTWozPKEwHMGaGsr0aCnWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DepBnhLrOtUkbRSj0sZYIba8ObQ61I7zNi7ZTSN7nw0=;
	b=mxqz34bKdpVvNiEvwGI0ErM+S0GCJOS1fVqvY2qptObyII+PCW4v/0kzQycHmrqFB8A3
	 nobwhpuCZGC6kZQASGjevbdzAietQ0tT3MbIWT0aGIaqXKAmzdsHawXPW73HJug2+AL6M
	 QiF9wbj+QXQGsnmnEkvhg5n5aB22f0CakQtnXx57qeLCjQ0lFIj3XAWvJdg40H3nBQ0Be
	 rx/WcBc6zrjUFKBiZxqOWOanKVHF+UIjrElm9vOVbH+J14+e/9PbDzSIA2OXuBgwAzbp8
	 x3eaDusMQ60srXV9HGc1waMVkPY/Kkd5/QGgwEOtEKXDhJccWIiJgWGcnRF2G7qZFgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVeLAYrK;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11C8606A33E
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 20:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E11C8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVeLAYrK
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so3760292c88.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798143900; x=1798748700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DepBnhLrOtUkbRSj0sZYIba8ObQ61I7zNi7ZTSN7nw0=;
        b=MVeLAYrKdERaoQjw9Jt4U4maC9S04ZZ9rzjiFQ/uV3W0bLH/S60d0pYaOR4WkvonR+
         RSDyO3nqkjpJ7yCXIs9+YTG9JiuDnd0/TMm/9nwBMf8i0sROmT3D8R57MVyZtCk363Ny
         B/YoC+/dOZOt7yxGLNrtetHJbFQ9rIwXM5ic61OAembQX6QKpwJ+sU8CJrTlesNQW1Dx
         fi+kzWmjO82iWGnNLHLdQO+X3H8q/ttAQWAXH1dtfWGbcR9eXDG0e0tZWAVEmVj6OXOq
         zJ8HSEuOAaH4JvzAAGQ9SyZOzNnET4BW6DxswK03tW3uVmxmxvKngh//COmzf63nT3Ye
         rJoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798143900; x=1798748700;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DepBnhLrOtUkbRSj0sZYIba8ObQ61I7zNi7ZTSN7nw0=;
        b=JG2kWPksLbYl33W225E4nNaYMFmyZDiIipby0URFFOAqUzPlFK58OAVt9QkY+lROin
         xV+h60Wf8olJ/viJvlH1UW871E8rMkOavPw/AY7qFSuhboXAHojkGehsCc15Z/D5QbLk
         q8W1lQ85ddDUWywsWqTKetuH+nm4xXHAqPxvw9fbenBsRf7/PFo2Dgxf4lMmLwn6n4b2
         F3WvfQfeIl+CLs6ILfYWKJbjtrLdcT8a3RPsn2T8PGOd4iMiov6pJiR8HxS0xOGphR+p
         5AAkC4eYMZ74goPxFMc8vHlGlrmZ3RhjC8QliuJvS3vGNbVBfu9OMDrrV9GiDBRzaw6R
         aNMw==
X-Forwarded-Encrypted: i=1; AL+hErEPFTznMCWCe6PIX9WLWiDb3WVSzZYLi5/eOPvUaoYSky8unT7V/avTPxnDO/OpT1r9cpadIAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHL3hAWFqzFTVo58+81yT5o5A1uVWC41jgHMjbtqzDWY3q1Wez
	Zu4sr9kbCz2hKJ1dSosObOyTZZBDtyWjmhWGOay93319dYFIWDpmKAyj
X-Gm-Gg: AZFdTZfvvSyeRnFW1EUMeY9wxKLNgO2RW9AxiyuaYz/ioQTeKlyASqfW/NNUOX/IRGY
	/nOhSyWz9sSnx2p9ojsO9K3UpbF+mnAOf6D3AX6dymOR2AMOIgdwXluLRZCyrvqkO0qEnlOwsvm
	6qnv46eyfuiaZwD50tx5XFlZPF3ywIDOjxgaLbufamzYdRDdMxhy7cNNdxAFaE7EXb0sl4QdbRu
	uPyjZrWi7ZumrwGQSbWyZnK9R2xVAe/P1f1k5r1iEjOoj8z++wJyyPtfgjouI7svFa6gdi0sVYS
	Gy7jiX9UACy2aKuQDgWrUdjjYD7d2qYn+oPIIoP03AgI/th+4rGxqhXlg/33lwIgYMMmKn4xneD
	NYk1Yz+z0nvAbjIJHG9WdMfOf1tXNYP6PlPHm1ZhrjxgqgHzx1Z34tlcf0dl9apm+Hkru7Qh9Sp
	j0P/HDjK6NvqHRBs9yF9PSESMgpdSy8NCV68gs11HYvpd3ZnQvZRAAs8h69/L6qBpEIErd1yGOu
	QEkYkBQ2fM80rlwxbVz/8/VP7qLQlMVs62ngtbYkAc4r96SWgCChxCQjG2YuIZLgRTjMVaDur7i
	8yq6K8a0AdB4L5IVezMzI5SX6gUOd3XAJXfJkqn1YHQtLe0j9U83tXWmGnlSqc6uHSO1M1mgkyg
	=
X-Received: by 2002:a05:7022:b156:10b0:1b7:75f6:3212 with SMTP id a92af1059eb24-1c9b26d24a6mr8404218c88.4.1798143899825;
        Thu, 24 Dec 2026 12:24:59 -0800 (PST)
Received: from localhost.localdomain ([174.85.53.2])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm52462920c88.7.2026.12.24.12.24.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:24:59 -0800 (PST)
From: Kyle Stanfield <kylesonfon@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	netdev@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-kernel@vger.kernel.org,
	Kyle Stanfield <kylesonfon@gmail.com>
Subject: [PATCH net] rust: net: netlink: handle error return in Family::has_listeners()
Date: Thu, 24 Dec 2026 12:24:27 -0800
Message-ID: <20261224202427.61403-1-kylesonfon@gmail.com>
X-Mailer: git-send-email 2.54.0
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

genl_has_listeners() returns a positive value if listeners exist,
returns zero if no listeners exist, or returns -EINVAL when the
group value is invalid.

The Rust wrapper Family::has_listeners() returns true if the return
code is non-zero, therefore treating error values as true.

Check `>0` instead so error returns evaluate to false.

Fixes: 5eaa5fbb6e6c ("rust: netlink: add raw netlink abstraction")
Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>
---
Keeping the existing bool return signature to avoid changes to
`drivers/android/binder/netlink.rs`. Happy to switch to a Result<bool>
if that is more idiomatic.

 rust/kernel/net/netlink.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/rust/kernel/net/netlink.rs b/rust/kernel/net/netlink.rs
index 1e7bd0949..23336ade8 100644
--- a/rust/kernel/net/netlink.rs
+++ b/rust/kernel/net/netlink.rs
@@ -246,7 +246,7 @@ pub const fn const_new(
     pub fn has_listeners(&self, group: u32) -> bool {
         // SAFETY: The family and init_net pointers are valid.
         unsafe {
-            bindings::genl_has_listeners(self.as_raw(), &raw mut bindings::init_net, group) != 0
+            bindings::genl_has_listeners(self.as_raw(), &raw mut bindings::init_net, group) > 0
         }
     }
 
-- 
2.54.0 (Apple Git-157)

